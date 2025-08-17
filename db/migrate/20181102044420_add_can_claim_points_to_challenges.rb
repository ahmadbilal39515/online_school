class AddCanClaimPointsToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :can_have_points_claimed, :boolean, null: false, default: true
  end
end
