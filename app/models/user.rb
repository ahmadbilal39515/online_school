class User < ApplicationRecord
  include RandomId, Archivable, Roles, Orderable
  attr_accessor :set_manual_password, :temporary_password, :school_id_for_create

  store_accessor :notification_settings,
    :has_seen_welcome_message,
    :has_seen_welcome_message_for_studios,
    :has_notifications_in_app,
    :has_notifications_via_email, :has_notifications_for_comments,
    :has_notifications_for_bulletin_board_posts, :has_notifications_for_peer_reviews,
    :has_notifications_for_has_eagle_bucks

  has_one_attached :avatar
  has_many :school_enrollments, dependent: :destroy
  has_many :schools, through: :school_enrollments
  has_many :studio_enrollments, through: :school_enrollments
  has_many :studios, through: :studio_enrollments
  has_many :challenges, foreign_key: :creator_id
  has_many :submissions
  has_many :smart_goals, through: :challenges, source: :challengeable, source_type: "SmartGoal"
  has_many :badge_plans
  has_many :badge_assignments, through: :badge_plans, source: :assignments
  has_many :council_memberships
  has_many :cash_balances
  has_many :mentorships_as_mentee, foreign_key: :mentee_id, class_name: "Mentorship", dependent: :destroy
  has_many :mentorships_as_mentor, foreign_key: :mentor_id, class_name: "Mentorship", dependent: :destroy
  has_many :mentors, through: :mentorships_as_mentee
  has_many :mentees, through: :mentorships_as_mentor
  has_many :messages_sent, foreign_key: :sender_id, class_name: "Message"
  has_many :mentor_invites_pending, -> { pending }, class_name: "MentorInvite"
  has_many :notifications, foreign_key: :recipient_id, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :messages_received, foreign_key: :recipient_id, class_name: "Message", dependent: :destroy
  has_one :access_and_use_agreement, dependent: :destroy

  before_validation :downcase_email
  before_validation :set_default_learner_mode, on: :create
  before_create :add_login_token, :fake_mentor_login, if: -> { role == "mentor" }

  validates :first_name, :last_name, :email, :role, presence: true, unless: -> { role == "mentor" }
  validate :uniqueness_of_email

  delegate :peer_reviews_given, :peer_reviews_received, to: :metrics

  scope :alphabetically, -> { order(first_name: :asc).order(last_name: :asc) }
  scope :students, -> { where role: "student" }
  scope :guides, -> { where role: "guide" }
  scope :school_admins, -> { where role: "school_admin" }
  scope :faculty, -> { where role: ["guide", "school_admin"] }
  scope :admins, -> { where role: ["guide", "school_admin", "super_admin"] }
  scope :mentors, -> { where role: ["mentor"] }

  def name
    nickname.presence || full_name
  end

  def full_name
    first_name + " " + last_name
  end

  def studio_enrollments_for school
    studio_enrollments.where(studio: school.studios)
  end

  def studios_for school
    studios.where(school: school)
  end

  def update_email_in_auth0
    Auth0Api.new.update_email(self)
  end

  def main_school
    schools.first.presence
  end

  def main_school_name
    self[:main_school_name] || main_school&.name
  end

  def badge_plan_for studio
    badge_plans.find_by(plan_template: studio.plan_templates) || BadgePlanSetup.new(badge_plans.build).from_default(studio)
  end

  def cash_balance_for studio
    CashBalance.find_by(user: self, studio: studio) || NoCashBalance.new
  end

  def is_birthday_today?
    birth_date && Date.current.day == birth_date.day && Date.current.month == birth_date.month
  end

  def is_council_member_of_studio studio
    council_memberships.detect { |m| m.studio == studio }
  end

  def create_and_add_to_auth0 school:, password: nil, role: nil
    role ||= self.role

    UserCreation.new(user: self, school: school, password: password, role: role).call
  end

  def resend_invite
    temporary_password = SecureRandom.hex(8)
    Auth0Api.new.update_password(auth0_uid, temporary_password)
    update!(temporary_password: temporary_password)
  end

  def metrics
    @_metrics ||= EagleMetricsDashboard.new(studio: Current.studio, user: self, viewer: Current.user)
  end

  def has_global_network?
    schools.where(global_network: true).exists?
  end

  def learner_schools
    School.joins(studios: :students).where(students: { user_id: id }).distinct
  end

  private

    def downcase_email
      self.email = email.downcase if email.present?
    end

    def set_default_learner_mode
      if role.in?(%w[school_admin guide])
        self.learner_mode_enabled = false if learner_mode_enabled.nil?
      else
        self.learner_mode_enabled = nil
      end
    end

    def add_login_token
      begin
        self.login_token = SecureRandom.hex(24)
      end while self.class.where(login_token: self.login_token).exists?
    end

    def fake_mentor_login
      begin
        self.email = self.nickname.parameterize + "_" + SecureRandom.hex(4)
      end while self.class.where(email: self.email).exists?

      begin
        self.auth0_uid = "no_auth_" + SecureRandom.hex(8)
      end while self.class.where(auth0_uid: self.auth0_uid).exists?
    end

    def uniqueness_of_email
      if existing_user = User.where.not(id: id).find_by(email: email)
        existing_user_studio = Current.school.primary_studio_for(self)
        errors.add(:email, "This email address is already being used by #{ existing_user.name }, #{ existing_user.archived? ? "an archived" : "a" } #{ existing_user.role.humanize } in the #{ "in the " + existing_user_studio.name + " Studio at " + existing_user_studio.school_name if existing_user_studio }.  Please use a different email address for one of the users.")
      end
    end

    def self.with_school_display_attributes(users_relation, school)
      tomorrow_date = Date.tomorrow

      users_relation
        .joins(sanitize_sql_array([
          "LEFT JOIN school_enrollments se_current ON se_current.user_id = users.id AND se_current.school_id = ?",
          school.id
        ]))
        .select(
          "users.*",
          "se_current.role as current_school_role",
          "(SELECT schools.name FROM school_enrollments se JOIN schools ON schools.id = se.school_id WHERE se.user_id = users.id ORDER BY schools.id ASC LIMIT 1) as main_school_name",
          sanitize_sql_array([
            "CASE
               WHEN se_current.role = 'student' THEN ?
               WHEN se_current.role IS NOT NULL THEN INITCAP(REPLACE(se_current.role, '_', ' '))
               WHEN users.role IS NOT NULL THEN INITCAP(REPLACE(users.role, '_', ' '))
               ELSE 'Unknown'
             END as computed_user_type",
            school.attendee_singular
          ]),
          sanitize_sql_array([
            "CASE
               WHEN users.role = 'student' THEN (
                 SELECT studios.name
                 FROM studio_enrollments studio_enr
                 JOIN studios ON studios.id = studio_enr.studio_id
                 WHERE studio_enr.school_enrollment_id = se_current.id
                   AND (studio_enr.end_date IS NULL OR studio_enr.end_date > ?)
                   AND studios.archived_at IS NULL
                 ORDER BY studio_enr.is_primary_studio DESC, studio_enr.id DESC
                 LIMIT 1
               )
             END as computed_primary_studio",
            tomorrow_date
          ])
        )
    end
end
