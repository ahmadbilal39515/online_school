class Progress::PendingBadgeReviewsController < ApplicationController
  def show
    @badge_assignments = current_studio.badge_assignments_pending_review.includes(:user, :badge, :peer_reviews).pending_peer_review
  end
end
