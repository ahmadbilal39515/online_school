class AddPlanTemplateLevelReferencesToBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    add_reference :badge_assignments, :plan_template_level, foreign_key: true
  end
end
