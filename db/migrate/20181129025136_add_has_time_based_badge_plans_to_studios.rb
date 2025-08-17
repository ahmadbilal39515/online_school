class AddHasTimeBasedBadgePlansToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :uses_time_based_badge_plans, :boolean, null: false, default: false
  end
end
