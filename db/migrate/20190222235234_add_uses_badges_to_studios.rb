class AddUsesBadgesToStudios < ActiveRecord::Migration[5.2]
  def change
    rename_column :studios, :uses_badge_planning, :uses_badges
    add_column :studios, :uses_badge_planning, :boolean, null: false, default: true
  end
end
