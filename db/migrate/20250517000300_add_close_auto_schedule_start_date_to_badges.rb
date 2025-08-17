class AddCloseAutoScheduleStartDateToBadges < ActiveRecord::Migration[7.0]
  def change
    add_column :badges, :close_auto_schedule_start_date, :datetime
  end
end
