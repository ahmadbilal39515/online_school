class PolishPeerReviewMigration < ActiveRecord::Migration[5.2]
  def change
    add_index :peer_reviews, [:reviewer_id, :peer_reviewable_type, :peer_reviewable_id], unique: true, name: "index_peer_reviews_on_reviewable_and_reviewer_id"
    remove_reference :peer_reviews, :badge_assignment
  end
end
