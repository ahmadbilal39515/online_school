class AddReviewedResultsToSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :survey_tasks, :has_reviewed_results, :boolean, null: false, default: false
  end
end
