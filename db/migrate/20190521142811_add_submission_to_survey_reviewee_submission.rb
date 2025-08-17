class AddSubmissionToSurveyRevieweeSubmission < ActiveRecord::Migration[5.2]
  def change
    add_reference :survey_reviewee_submissions, :submission, foreign_key: true
  end
end
