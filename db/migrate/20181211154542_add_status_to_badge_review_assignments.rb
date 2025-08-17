class AddStatusToBadgeReviewAssignments < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_review_assignments, :status, :string, null: false, default: ""
    add_column :badge_review_assignments, :status_changed_at, :datetime
  end
end
