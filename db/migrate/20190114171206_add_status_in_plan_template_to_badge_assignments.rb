class AddStatusInPlanTemplateToBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_assignments, :status_in_plan_template, :string, null: false, default: ""
  end
end
