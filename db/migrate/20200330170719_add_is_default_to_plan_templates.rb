class AddIsDefaultToPlanTemplates < ActiveRecord::Migration[5.2]
  def change
    add_column :plan_templates, :is_default, :boolean, null: false, default: false
  end
end
