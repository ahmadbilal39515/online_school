class AddCanBeCompletedByToOneOffTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :one_off_tasks, :can_be_completed_by, :string, null: false, default: ""
  end
end
