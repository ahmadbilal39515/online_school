class ChangePointsTargetColumns < ActiveRecord::Migration[5.2]
  def change
    remove_column :challenges, :point_target, :integer
    add_column :one_off_tasks, :points_target, :integer
    add_column :one_off_tasks, :points_instructions, :text, null: false, default: ""
  end
end
