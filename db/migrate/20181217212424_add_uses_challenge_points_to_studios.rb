class AddUsesChallengePointsToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :uses_challenge_points, :boolean, null: false, default: true
  end
end
