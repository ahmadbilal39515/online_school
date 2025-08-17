class RenameBadgePeerReviewsToPeerReviews < ActiveRecord::Migration[5.2]
  def change
    rename_table :badge_peer_reviews, :peer_reviews
    add_reference :peer_reviews, :peer_reviewable, polymorphic: true, index: { name: 'index_peer_reviews_on_peer_reviewable_type_and_id' }
  end
end
