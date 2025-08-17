class AddStatusToBadgePlansAndBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_plans, :status, :string, null: false, default: ""
    add_column :badge_plans, :status_changed_at, :datetime
    add_column :badge_assignments, :status_changed_at, :datetime
  end
end
