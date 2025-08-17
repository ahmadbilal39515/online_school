class AddMaxMinQualityScoresToSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :survey_tasks, :min_quality_score, :integer
    add_column :survey_tasks, :max_quality_score, :integer
  end
end
