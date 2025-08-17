class AddUniquenessIndexToBadgeSubmissions < ActiveRecord::Migration[5.2]
  def change
    remove_index :badge_submissions, :badge_assignment_id
    add_index :badge_submissions, :badge_assignment_id, unique: true
  end
end
