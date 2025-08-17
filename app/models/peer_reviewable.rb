module PeerReviewable
  extend ActiveSupport::Concern

  included do
    has_many :peer_reviews, as: :peer_reviewable, dependent: :destroy
    has_many :peer_approvals, -> { approved }, as: :peer_reviewable, class_name: "PeerReview"
    has_many :peer_denials, -> { denied }, as: :peer_reviewable, class_name: "PeerReview"
    has_many :reviewers, through: :peer_reviews
    has_many :approvers, -> { where("peer_reviews.status = ?", "approved") }, through: :peer_reviews, source: :reviewer
    has_many :deniers, -> { where("peer_reviews.status = ?", "denied") }, through: :peer_reviews, source: :reviewer

    def self.pending_peer_review
      select { |p| !p.are_reviews_met? }
    end
  end

  def number_of_peer_approvals_required
    raise NotImplementedError, "#{self.class.name} should have implemented..."
  end
  
  def completed_by_me?
    raise NotImplementedError, "#{self.class.name} should have implemented..."
  end

  def reviewee
    user
  end

  def find_or_build_peer_review user
    peer_reviews.find_by(reviewer: user) || peer_reviews.build(status: "not_reviewed_yet")
  end

  def are_reviews_met?
    return true if number_of_peer_approvals_required < 1
    peer_approvals.size >= number_of_peer_approvals_required
  end

  def peer_reviewable_parent
    parent
  end

  def peer_review_ratio
    return 1 unless number_of_peer_approvals_required && number_of_peer_approvals_required > 0
    ratio = peer_approvals.size.to_f / number_of_peer_approvals_required
    ratio = 1 if ratio > 1
    return ratio
  end

  def ready_for_peer_review?
    status.in?(["in_review", "approved", "denied"])
  end
  
  def not_ready_for_peer_review?
    status.in?(["in_progress", "pending", "not_yet_started"])
  end

  def peers_awaiting_review **options
    nil
  end

  def my_peer_review
    Current.user.student? && peer_reviews.find_by(reviewer: Current.user)
  end
end
