class AddCategoryToSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    add_reference :survey_tasks, :category, foreign_key: true
  end
end
