class NoBadgeAssignment
  attr_accessor :badge, :user

  delegate :first_name, to: :user, prefix: true

  def initialize badge: nil, user: nil
    @badge = badge
    @user = user
  end

  def status
    "not_on_badge_plan"
  end

  def full_status
    "not_on_badge_plan"
  end

  def status_changed_at
    nil
  end

  def submission
    NoSubmission.new
  end

  def submitted?
    false
  end

  def peer_reviews
    PeerReview.none
  end

  def reviewers
    User.none
  end

  def find_or_build_peer_review user
    PeerReview.none
  end

  def number_of_peer_approvals_required
    (badge && badge.number_of_peer_approvals_required) || 0
  end

  def persisted?
    false
  end

  def is_extra?
    false
  end

  def earned?
    false
  end

  def denied?
    false
  end
  
  def in_review?
    false
  end
  
  def in_progress?
    true
  end

  def peer_approvals
    PeerReview.none
  end

  def peer_denials
    PeerReview.none
  end

  def progress
    @_progress ||= BadgeProgress.new(badge: badge, user: user)
  end

  def peer_reviewable_parent
    badge
  end

  def ready_for_peer_review?
    false
  end

  def not_ready_for_peer_review?
    true
  end

  def are_reviews_met?
    false
  end

  def completed_by_me?
    false
  end

  def peers_awaiting_review **options
    nil
  end
end
