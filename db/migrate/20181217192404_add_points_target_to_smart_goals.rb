class AddPointsTargetToSmartGoals < ActiveRecord::Migration[5.2]
  def change
    add_column :smart_goals, :points_target, :integer
  end
end
