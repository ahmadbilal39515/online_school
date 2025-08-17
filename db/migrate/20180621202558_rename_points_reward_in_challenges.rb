class RenamePointsRewardInChallenges < ActiveRecord::Migration[5.2]
  def change
    rename_column :challenges, :points_reward, :point_target
  end
end
