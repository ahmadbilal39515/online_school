class AddCanAllUseToPlanTemplates < ActiveRecord::Migration[5.2]
  def change
    add_column :plan_templates, :can_all_use, :boolean, null: false, default: false
  end
end
