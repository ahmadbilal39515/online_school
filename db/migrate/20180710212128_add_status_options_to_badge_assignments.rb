class AddStatusOptionsToBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_assignments, :submitted_at, :datetime
  end
end
