class CreateSurveyQuestionSubmissions < ActiveRecord::Migration[5.2]
  def change
    create_table :survey_question_submissions do |t|
      t.references :survey_reviewee_submission, foreign_key: true, index: { name: 'index_surveyquestionsubmissions_on_surveyrevieweesubmissionid' }
      t.references :survey_question, foreign_key: true
      t.integer :rating
      t.text :comment, null: false, default: ""

      t.timestamps
    end
  end
end
