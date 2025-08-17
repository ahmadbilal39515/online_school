class AddRandomIdAndStatusToPlanTemplates < ActiveRecord::Migration[5.2]
  def change
    add_column :plan_templates, :random_id, :string, null: false, default: ""
    rename_column :plan_templates, :status_updated_at, :status_changed_at
  end
end
