class BadgeAssignment < ApplicationRecord
  include PeerReviewable, Orderable, Notifiable, Commentable

  STATUSES_ORDERED = ["transfer", "approved", "in_review", "denied", "in_progress"]

  before_destroy :check_if_can_be_destroyed

  belongs_to :badge_plan, touch: true
  belongs_to :session, optional: true
  belongs_to :badge, optional: true
  belongs_to :plan_template_level, optional: true
  belongs_to :approver, class_name: "User", optional: true
  belongs_to :placeholder_category, class_name: "Category", optional: true

  has_one :plan_template, through: :badge_plan
  has_one :user, through: :badge_plan
  has_one :year, through: :session
  has_one :category, through: :badge
  has_one :submission, class_name: "BadgeSubmission"
  has_one :studio, through: :badge
  has_one :school, through: :studio

  validates :status, inclusion: { in: STATUSES_ORDERED }
  validates :status_in_plan_template, inclusion: { in: ["", "placeholder", "required"] }
  validates :badge_plan_id, uniqueness: { scope: :badge_id,
    message: "This badge is already assigned to this badge plan" }, if: -> { badge_id }
  validate :placeholders_have_a_category, if: -> { badge_id.nil? }

  delegate :name, :image, to: :badge, prefix: true, allow_nil: true
  delegate :name, to: :badge, prefix: false, allow_nil: true
  delegate :number_of_peer_approvals_required, to: :badge
  delegate :name, :first_name, :email, :peer_reviews_given, :peer_reviews_received, 
            to: :user, prefix: true
  delegate :name, :first_name, to: :approver, prefix: true
  delegate :dates_to_s, :start_date, to: :session, prefix: true
  delegate :school_years, :sessions, :setup_for_time_based?, to: :badge_plan, prefix: true
  delegate :available_badges, :available_badges_for_category, to: :badge_plan
  delegate :position, to: :plan_template_level, prefix: true
  scope :approved, -> { where(status: "approved") }
  scope :transfer, -> { where(status: "transfer") }
  scope :earned, -> { where(status: ["approved", "transfer"]) }
  scope :in_review, -> { where(status: "in_review") }
  scope :remaining, -> { where.not(status: ["approved", "transfer"]) }
  scope :active, -> { where(archived_at: nil) }
  scope :placeholders, -> { where(badge_id: nil) }
  scope :filled, -> { where.not(badge_id: nil) }
  scope :status, -> (status) { where status: status }
  scope :without_level, -> { where(plan_template_level_id: nil) }
  scope :scheduled, -> { where.not(session_id: nil) }
  scope :by_session_start_at, -> { includes(:session).order("sessions.start_date ASC") }
  scope :by_status, -> { order(order_by_status) }
  scope :most_recent_status_change, -> { order(status_changed_at: :asc) }
  scope :oldest_status_change, -> { order(status_changed_at: :desc) }
  scope :by_level, -> { includes(:plan_template_level).order("plan_template_levels.position ASC") }
  scope :ordered, -> { by_status.by_session_start_at.by_level.oldest.active }

  def category
    super.presence || placeholder_category
  end

  def earned?
    approved? || transfer?
  end

  def approved?
    status == "approved"
  end

  def denied?
    status == "denied"
  end

  def in_review?
    status == "in_review"
  end

  def in_progress?
    status == "in_progress"
  end

  def transfer?
    status == "transfer"
  end

  def submitted?
    status != "in_progress"
  end

  def overdue?
    session && session.end_date < Time.current.to_date
  end

  def is_placeholder?
    badge_id.nil?
  end

  def unscheduled?
    session_id.nil?
  end

  def is_requirement?
    status_in_plan_template == "required" || status_in_plan_template == "placeholder"
  end

  def is_extra?
    status_in_plan_template == ""
  end

  def is_removable?
    is_extra? || ( status_in_plan_template == "placeholder" && badge_id.present? )
  end

  def archive
    update(archived_at: Time.current)
  end

  def reactivate_with_params assignment_params
    update(assignment_params.merge({ archived_at: nil }))
  end

  def full_status
    return "transfer" if transfer?
    return "in_review" if in_review?
    return "approved" if approved?
    return "denied" if denied?
    return "overdue" if overdue?
    return "in_progress" if progress.available?
    return "not_yet_started"
  end

  def available_levels_to_move_to
    badge_plan.levels.by_position.where(id: badge_plan.assignments_for_category(category).placeholders.pluck(:plan_template_level_id) + [plan_template_level_id])
  end

  def remove_from_badge_plan
    BadgeAssignmentSetup.new(self).remove_from_badge_plan
  end

  def swap_placeholder_for_existing_badge badge
    BadgeAssignmentSetup.new(self).swap_placeholder_for_existing_badge(badge)
  end

  def move_to_new_level new_level
    BadgeAssignmentSetup.new(self).move_to_new_level(new_level)
  end

  def put_placeholder_in_place
    BadgeAssignmentSetup.new(self).put_placeholder_in_place
  end

  def notifiable_path host: nil
    [school, studio, :progress, host.presence || user, badge]
  end

  def send_review_notifications
    # NotificationsMailer.badge_review_change(@badge_assignment).deliver_now
    Notification.create!(recipient: user, triggerer: approver, notifiable: self, custom_occasion: "review", properties: { review_status: status })
  end

  def skip_notifications_on_create
    true
  end

  def progress
    @_progress ||= BadgeProgress.new(badge: badge, user: user, badge_assignment: self)
  end

  def peer_reviewable_parent
    badge
  end

  def peers_awaiting_review
    self.class.where(badge: badge).includes(:peer_reviews, :badge).in_review.pending_peer_review
  end

  def completed_by_me?
    mine = self.class.find_by(badge_plan: Current.user.badge_plans, badge: badge)
    mine && (mine.earned? || mine.in_review?)
  end

  private

    def placeholders_have_a_category
      if placeholder_category_id.nil?
        errors.add(:placeholder_category, "Placeholder needs a category")
      end
    end

    def check_if_can_be_destroyed
      return if badge_id.nil?
      errors.add :base, "you can't delete this"
      throw(:abort)
    end

    def self.order_by_status
      query = "CASE"
      STATUSES_ORDERED.each_with_index do |p, i|
        query << " WHEN badge_assignments.status = '#{p}' THEN #{i}"
      end
      query << " END"
      Arel.sql(query)
    end
end
