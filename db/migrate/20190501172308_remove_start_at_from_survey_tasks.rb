class RemoveStartAtFromSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    remove_column :survey_tasks, :start_at, :datetime
  end
end
