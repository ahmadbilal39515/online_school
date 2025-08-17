class ChangeTileSizesForStudioBadges < ActiveRecord::Migration[5.2]
  def change
    remove_column :studios, :uses_badge_plan_big_tiles, :boolean, null: false, default: false
    add_column :studios, :badge_plan_tile_size, :string, null: false, default: "sm"
  end
end
