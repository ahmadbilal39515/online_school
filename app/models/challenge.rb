class Challenge < ApplicationRecord
  include RandomId, Statusable, Commentable, DueDateable, Rateable, Cloneable

  VERSIONABLE_TYPES = ["BadgeTask", "OneOffTask", "MentorMessageTask", "Launch"]

  belongs_to :creator, class_name: "User", optional: true
  belongs_to :studio
  belongs_to :school
  belongs_to :parent, polymorphic: true, optional: true
  belongs_to :challengeable, polymorphic: true, optional: true, touch: true

  has_many :submissions, dependent: :destroy
  has_many :submittors, through: :submissions, class_name: "User"
  has_many :custom_due_dates, dependent: :destroy
  has_many :challenge_assignments, class_name: "ChallengeAssignment", dependent: :destroy
  has_many :assignees, -> { distinct }, through: :challenge_assignments, source: :user

  after_save :appropriate_touch
  after_destroy :appropriate_touch

  validate :only_one_smart_goal_for_smart_method_per_day, on: :create, if: :smart_goal_challenge?
  validate :milestone_and_parent_are_in_sync, if: :badge_challenge?

  delegate :category, :locked?,
           :points_target, :available_for, :show_template,
           :copiable?, :editable?, :cloner_class,
           :local_archive_procedures,
           :active_through_tree?, :student_created?,
           :notifiable_path, :should_touch_studio, :should_touch_creator,
           to: :challengeable
  delegate :allows_for_submission_content?, to: :challengeable, prefix: true
  delegate :name, :badge, :position, :milestone_position, :milestone, :smart_method, :survey_task, to: :challengeable, allow_nil: true
  delegate :name, :id, to: :category, prefix: true
  delegate :name, to: :badge, prefix: true
  delegate :first_name, :name, to: :creator, prefix: true

  scope :newest, -> { order due_date: :desc }
  scope :oldest, -> { order due_date: :asc }
  scope :required, -> { where required: true }
  scope :optional, -> { where required: false }
  scope :by_type, -> (type) { where challengeable_type: type }
  scope :created_by, -> (user) { where creator: user }


  def self.get_challengeables
    includes(:challengeable).map(&:challengeable).compact
  end

  def self.by_category category
    includes(challengeable: :category).select { |c| c.category == category }
  end

  def submission_by user
    submissions.find_by(user: user) || submissions.build(user: user)
  end

  def optional?
    !required
  end

  def type
    challengeable_type
  end

  def smart_goal_challenge?
    challengeable_type == "SmartGoal"
  end

  def badge_challenge?
    challengeable_type == "BadgeTask"
  end

  def launch_challenge?
    challengeable_type == "Launch"
  end
  
  def close_challenge?
    challengeable_type == "Close"
  end

  def due_date_for user
    return due_date unless can_have_custom_due_dates && user
    custom_due_date(user).try(:due_date) || due_date
  end

  def custom_due_date user
    custom_due_dates.detect { |d| d.user_id == user.id }
  end

  def student_scheduled?
    can_have_custom_due_dates
  end

  def not_yet_scheduled?
    due_date.nil? && !can_have_custom_due_dates
  end

  def assigned_to? user
    assignees.empty? || assignees.include?(user) || user.admin_role?
  end

  def shift_due_date hours_difference: 0, minutes_difference: 0
    due_date && update_attribute(:due_date, due_date + hours_difference.hours + minutes_difference.minutes)
  end

  def trigger_submission_actions submission
    auto_schedule_custom_due_date(submission) if student_scheduled? && due_date_for(submission.user).nil?
  end

  private

    def only_one_smart_goal_for_smart_method_per_day
      existing_challenge = Challenge.where(challengeable_type: "SmartGoal", due_date: due_date, creator: creator, status: "published").where.not(id: id).includes(:challengeable).map(&:challengeable).detect { |ca| challengeable.smart_method == ca.smart_method }
      if existing_challenge
        errors.add(:challengeable_id, "A SMART Goal already exists for this SMART Method")
      end
    end

    def milestone_and_parent_are_in_sync
      if challengeable.milestone_id != parent_id
        errors.add(:parent_id, "Milestone ID isn't in sync")
      end
    end

    def auto_schedule_custom_due_date submission
      custom_due_dates.create(due_date: submission.created_at, user: submission.user)
    end

    def appropriate_touch
      studio.touch if should_touch_studio
      creator.touch if should_touch_creator
    end
end
