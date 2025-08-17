class AddBadgePlanToBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    remove_reference :badge_assignments, :user
    add_reference :badge_assignments, :badge_plan, foreign_key: true
  end
end
