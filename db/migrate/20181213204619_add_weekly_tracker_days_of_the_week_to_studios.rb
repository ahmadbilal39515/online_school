class AddWeeklyTrackerDaysOfTheWeekToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :weekly_tracker_days_of_the_week, :string, null: false, default: ""
  end
end
