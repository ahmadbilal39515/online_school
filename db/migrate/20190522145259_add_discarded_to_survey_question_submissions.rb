class AddDiscardedToSurveyQuestionSubmissions < ActiveRecord::Migration[5.2]
  def change
    add_reference :survey_question_submissions, :discarder, foreign_key: { to_table: :users }
    add_column :survey_question_submissions, :discarded_at, :datetime
  end
end
