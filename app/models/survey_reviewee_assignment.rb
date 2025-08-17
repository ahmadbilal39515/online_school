class SurveyRevieweeAssignment < ApplicationRecord
  belongs_to :user
  belongs_to :survey_task
end
