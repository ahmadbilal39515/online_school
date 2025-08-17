class AddRateableToChallengesAndBadges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :is_rateable, :boolean, null: false, default: false
    add_column :badges, :is_rateable, :boolean, null: false, default: false
  end
end
