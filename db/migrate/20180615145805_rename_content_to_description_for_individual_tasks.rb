class RenameContentToDescriptionForIndividualTasks < ActiveRecord::Migration[5.2]
  def change
    rename_column :individual_tasks, :content, :description
  end
end
