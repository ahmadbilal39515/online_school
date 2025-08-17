class AddShouldShowNextUpInTracker < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :should_show_next_up_in_weekly_tracker, :boolean, null: false, default: true
  end
end
