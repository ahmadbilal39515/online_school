class AddDeliveryDaysToBadges < ActiveRecord::Migration[7.0]
  def change
    add_column :badges, :delivery_days, :string, array: true, default: []
    add_column :badges, :launch_auto_schedule_start_date, :datetime
    add_column :badges, :challenge_auto_schedule_start_date, :datetime
  end
end
