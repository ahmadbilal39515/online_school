class CreateBadgeReviewAssignments < ActiveRecord::Migration[5.2]
  def change
    create_table :badge_review_assignments do |t|
      t.references :reviewer, index: true, foreign_key: { to_table: :users }
      t.references :badge_assignment, index: true, foreign_key: true

      t.timestamps
    end
  end
end
