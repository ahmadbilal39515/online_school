class Studio < ApplicationRecord
  include RandomId, Archivable, ChallengeCreator, Orderable, Cloneable
  attr_accessor :studio_source_id_for_create, :start_date
  serialize :weekly_tracker_days_of_the_week
  has_one_attached :intro_video

  belongs_to :school
  has_many :active_categories, -> { active }, class_name: "Category"
  has_many :categories, dependent: :destroy
  has_many :smart_methods, through: :categories
  has_many :active_smart_methods, through: :categories
  has_many :available_smart_method_categories, through: :active_smart_methods, source: :category
  has_many :studio_enrollments
  has_many :active_studio_enrollments, -> { active }, class_name: "StudioEnrollment"
  has_many :school_enrollments, through: :studio_enrollments
  has_many :active_school_enrollments, through: :active_studio_enrollments, source: :school_enrollment
  has_many :users, through: :school_enrollments
  has_many :students, -> { students.active }, through: :active_school_enrollments, source: :user
  has_many :guides, -> { guides.active }, through: :active_school_enrollments, source: :user
  has_many :school_admins, through: :school
  has_many :calendars
  has_many :plan_templates, dependent: :destroy
  has_many :badges
  has_many :active_badges, -> { active }, class_name: "Badge"
  has_many :active_and_draft_badges_alphabetically, -> { active_and_draft.alphabetically }, class_name: "Badge"
  has_many :years, -> { includes(sessions: :badge_assignments).chronological }
  has_many :sessions, through: :years
  has_many :badge_plans, through: :plan_templates
  has_many :badge_assignments, through: :badge_plans, source: :assignments
  has_many :badge_assignments_pending_review, -> { includes(:peer_reviews, :peer_approvals, :peer_denials).in_review.oldest_status_change }, through: :badge_plans, source: :assignments
  has_many :plan_template_levels, through: :plan_templates, source: :levels
  has_many :cash_transactions, dependent: :destroy
  has_many :cash_transaction_reasons, dependent: :destroy
  has_many :active_cash_transaction_reasons, -> { active }, class_name: "CashTransactionReason"
  has_many :cash_resets
  has_many :council_memberships
  has_many :council_members, through: :council_memberships, source: :user
  has_many :mentor_category_hidings
  has_many :hidden_from_mentors_categories, through: :mentor_category_hidings, source: :category
  has_many :challenges
  has_many :submissions, through: :challenges
  has_many :survey_tasks, -> { includes(:challenge) }, through: :challenges, source: :challengeable, source_type: "SurveyTask"
  has_one :post_board, dependent: :destroy
  has_many :post_board_posts, through: :post_board, source: :posts

  validates :name, presence: true
  validates :use_ratings_by_default, inclusion: { in: ["enabled", "disabled"] }

  delegate :time_zone, :attendee_plural, :attendee_singular, to: :school, allow_nil: true
  delegate :name, to: :school, prefix: true

  scope :default_studios, -> { where(can_be_used_as_template: true).active }
  scope :shown_in_directory, -> { active.where(is_excluded_from_directory: false) }

  def not_other_type?
    studio_type.present? && studio_type.downcase != 'other'
  end

  def everyone
    User.where(id: students + guides + school_admins)
  end

  def faculty
    User.where(id: guides + school_admins)
  end

  def is_enrolled? user
    user.in?(users)
  end

  def find_enrollment user
    user.studio_enrollments.find_by(studio: self)
  end

  def type
    elementary? ? "es" : "mslp"
  end

  def elementary?
    weekly_tracker == "elementary"
  end

  def non_elementary?
    weekly_tracker != "elementary"
  end

  def pending_cash_transactions
    CashAppeal.where(cash_transaction: cash_transactions).in_review.includes(cash_transaction: [:to, :from, :for]).order(created_at: :desc)
  end

  def post_board
    @_post_board ||= ( super || PostBoard.find_or_create_by(studio: self) )
  end

  def rating_by_default
    use_ratings_by_default == "enabled"
  end

  def uses_smart_goals?
    active_smart_methods.present?
  end

  def uses_mission_control?
    mission_control_tools_enabled = 0
    mission_control_tools_enabled += 1 if uses_challenge_points
    mission_control_tools_enabled += 1 if uses_badge_planning
    mission_control_tools_enabled += 1 if uses_eagle_bucks
    mission_control_tools_enabled > 1
  end

  def dynamic_intro_video
    return intro_video if intro_video.attached?
    return clone_source.intro_video if clone_source.present? && clone_source.intro_video.attached?
    return GeneralSetting.find_or_create_by(id: 1).default_studio_intro_video if GeneralSetting.find_or_create_by(id: 1).default_studio_intro_video.attached?
  end

  alias_method :mslp?, :non_elementary?
end
