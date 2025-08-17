class AddArchivedAtToBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_assignments, :archived_at, :datetime
  end
end
