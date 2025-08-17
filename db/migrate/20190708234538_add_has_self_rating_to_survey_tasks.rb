class AddHasSelfRatingToSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :survey_tasks, :can_self_review, :boolean, null: false, default: false
  end
end
