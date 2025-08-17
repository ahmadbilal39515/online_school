class AddPositionToBadgeTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :badge_tasks, :position, :integer
  end
end
