class AddScheduledDayToChallenges < ActiveRecord::Migration[7.0]
  def change
    add_column :challenges, :scheduled_day, :integer
  end
end
