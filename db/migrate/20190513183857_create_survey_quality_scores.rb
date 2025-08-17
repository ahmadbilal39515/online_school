class CreateSurveyQualityScores < ActiveRecord::Migration[5.2]
  def change
    create_table :survey_quality_scores do |t|
      t.references :survey_question_submission, foreign_key: true
      t.references :reviewer, foreign_key: { to_table: :users }
      t.integer :score

      t.timestamps
    end
  end
end
