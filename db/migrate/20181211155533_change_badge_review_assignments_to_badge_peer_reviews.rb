class ChangeBadgeReviewAssignmentsToBadgePeerReviews < ActiveRecord::Migration[5.2]
  def change
    rename_table :badge_review_assignments, :badge_peer_reviews
  end
end
