class RenameIndividualTasksToOneOffTasks < ActiveRecord::Migration[5.2]
  def change
    rename_table :individual_tasks, :one_off_tasks
  end
end
