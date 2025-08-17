class AddBadgePlanTilesToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :uses_badge_plan_big_tiles, :boolean, null: false, default: false
  end
end
