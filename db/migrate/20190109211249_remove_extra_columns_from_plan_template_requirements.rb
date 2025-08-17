class RemoveExtraColumnsFromPlanTemplateRequirements < ActiveRecord::Migration[5.2]
  def change
    remove_column :plan_template_requirements, :number_of_badges, :integer, null: false, default: 0
    remove_column :plan_template_requirements, :ref_id, :integer
  end
end
