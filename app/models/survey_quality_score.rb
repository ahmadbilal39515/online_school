class SurveyQualityScore < ApplicationRecord
  belongs_to :survey_question_submission
  belongs_to :reviewer, class_name: "User"

  validates :score, presence: true

  delegate :comment, :rating, :rating_mood, to: :survey_question_submission
end
