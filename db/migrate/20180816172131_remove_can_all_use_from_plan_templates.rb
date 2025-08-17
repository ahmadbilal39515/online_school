class RemoveCanAllUseFromPlanTemplates < ActiveRecord::Migration[5.2]
  def change
    remove_column :plan_templates, :can_all_use, :boolean
  end
end
