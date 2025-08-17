class CreateSurveyRevieweeAssignments < ActiveRecord::Migration[5.2]
  def change
    create_table :survey_reviewee_assignments do |t|
      t.references :user, foreign_key: true
      t.references :survey_task, foreign_key: true

      t.timestamps
    end
  end
end
