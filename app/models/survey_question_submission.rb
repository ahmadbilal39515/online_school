class SurveyQuestionSubmission < ApplicationRecord
  belongs_to :survey_reviewee_submission
  belongs_to :survey_question
  belongs_to :discarder, class_name: "User", optional: true

  has_one :reviewer, through: :survey_reviewee_submission
  has_one :reviewee, through: :survey_reviewee_submission

  has_many :quality_scores, class_name: "SurveyQualityScore"

  validate :not_blank

  delegate :first_name, :name, to: :reviewee, prefix: true
  delegate :first_name, :name, to: :reviewer, prefix: true

  scope :reviewable, -> { where.not comment: "" }
  scope :discarded, -> { where.not discarded_at: nil }
  scope :accepted, -> { where(discarded_at: nil).published }
  scope :published, -> { joins(:survey_reviewee_submission).merge(SurveyRevieweeSubmission.accepted) }
  scope :quality_scored, -> { accepted.joins(:quality_scores).group('survey_question_submissions.id').having('AVG(survey_quality_scores.score) >= ?', 0) }

  def rating_mood
    return nil unless rating
    if rating <= 2
      "negative"
    elsif rating == 3
      "neutral"
    elsif rating >= 4
      "positive"
    end
  end

  private

    def not_blank
      if comment.blank? && rating.blank?
        errors.add(:rating, "Please add a rating or a comment.")
      end
    end
end
