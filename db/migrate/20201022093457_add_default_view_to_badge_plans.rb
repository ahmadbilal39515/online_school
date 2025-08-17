class AddDefaultViewToBadgePlans < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_plans, :default_view, :string, null: false, default: ""
  end
end
