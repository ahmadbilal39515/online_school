class CreateSurveyRevieweeSubmissions < ActiveRecord::Migration[5.2]
  def change
    create_table :survey_reviewee_submissions do |t|
      t.references :reviewer, index: true, foreign_key: { to_table: :users }
      t.references :reviewee, index: true, foreign_key: { to_table: :users }
      t.references :survey_task, foreign_key: true

      t.timestamps
    end
  end
end
