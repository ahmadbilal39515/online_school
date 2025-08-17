class AddBadgeSizeToPlanTemplates < ActiveRecord::Migration[5.2]
  def change
    add_column :plan_templates, :badge_size, :string, null: false, default: ""
  end
end
