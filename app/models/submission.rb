class Submission < ApplicationRecord
  include PeerReviewable, MessageTrigger, Versionable, SubmissionForRateable

  after_create :trigger_challenge_actions

  belongs_to :challenge, counter_cache: true
  belongs_to :user, touch: true

  has_one :studio, through: :challenge
  has_one :school, through: :challenge
  has_one :smart_method, through: :challenge
  has_many :messages_triggered, as: :trigger, class_name: "Message"

  after_save :appropriate_touch
  after_destroy :appropriate_touch

  validates :challenge_id, uniqueness: { scope: :user_id,
    message: "You have already completed this challenge" }

  delegate :locked?, :category, :challengeable, to: :challenge
  delegate :points_target, :submission_undo, to: :challengeable, prefix: true, allow_nil: true
  delegate :type, :due_date, :due_date_for, :additional_question, :random_id,
           :optional?, :can_have_points_claimed,
           :number_of_peer_approvals_required,
           :has_soft_deadline, :name, :new_rating,
           :student_scheduled?, :submission_by,
            to: :challenge, prefix: true
  delegate :badge, :number_of_peer_approvals_required, to: :challenge, allow_nil: true
  delegate :first_name, :last_name, :name, :mentors, to: :user, prefix: true

  alias :parent :challenge

  def status
    return "opted-out" if opt_out
    return "in_review" if challenge_number_of_peer_approvals_required > 0 && (challenge_number_of_peer_approvals_required > peer_approvals.size)
    return "late" if !challenge_has_soft_deadline && (challenge_due_date && (challenge_due_date < created_at))
    "completed"
  end

  def verified_points
    return 0 if !are_reviews_met?
    return points_earned
  end

  def can_have_content?
    challenge.can_have_submission_content && challenge.challengeable_allows_for_submission_content?
  end

  def undo
    challengeable_submission_undo(self)
  end

  def notifiable_path
    [school, studio, :progress, user, challenge]
  end

  def new_custom_due_date
    challenge.custom_due_dates.build(user: user)
  end

  def peers_awaiting_review
    self.class.where(challenge: challenge).includes(:peer_reviews, :challenge).pending_peer_review
  end

  def completed_by_me?
    Current.user.student? && challenge_submission_by(Current.user).persisted?
  end

  private

    def trigger_challenge_actions
      challenge.trigger_submission_actions(self)
    end

    def should_create_version_for_type?
      challenge_type.in? Challenge::VERSIONABLE_TYPES
    end

    def appropriate_touch
      studio.badge_assignments.find_by(badge_plan: user.badge_plans, badge: badge).try(:touch) if challenge.type == "BadgeTask"
    end
end
