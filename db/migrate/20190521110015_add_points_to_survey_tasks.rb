class AddPointsToSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :survey_tasks, :points_target, :integer
    add_column :survey_tasks, :points_instructions, :text, null: false, default: ""
  end
end
