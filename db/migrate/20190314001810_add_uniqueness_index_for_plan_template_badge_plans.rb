class AddUniquenessIndexForPlanTemplateBadgePlans < ActiveRecord::Migration[5.2]
  def change
    add_index :badge_plans, [:plan_template_id, :user_id], unique: true
  end
end
