class AddMaxAndMinRatingsToSurveyTask < ActiveRecord::Migration[5.2]
  def change
    add_column :survey_tasks, :max_rating, :integer
    add_column :survey_tasks, :min_rating, :integer
  end
end
