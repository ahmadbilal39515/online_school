class SurveyRevieweeSubmission < ApplicationRecord
  belongs_to :reviewer, class_name: "User"
  belongs_to :reviewee, class_name: "User"
  belongs_to :survey_task
  belongs_to :submission, optional: true

  has_many :answers, class_name: "SurveyQuestionSubmission", inverse_of: :survey_reviewee_submission, dependent: :destroy
  has_many :quality_scored_answers, -> { quality_scored }, class_name: "SurveyQuestionSubmission", inverse_of: :survey_reviewee_submission, dependent: :destroy
  has_many :accepted_answers, -> { accepted }, class_name: "SurveyQuestionSubmission", inverse_of: :survey_reviewee_submission, dependent: :destroy
  has_many :discarded_answers, -> { discarded }, class_name: "SurveyQuestionSubmission", inverse_of: :survey_reviewee_submission, dependent: :destroy

  scope :accepted, -> { where.not submission_id: nil }
  scope :not_accepted, -> { where submission_id: nil }

  accepts_nested_attributes_for :answers, reject_if: :reject_answers, allow_destroy: true

  delegate :first_name, :name, to: :reviewee, prefix: true
  delegate :first_name, :name, to: :reviewer, prefix: true
  delegate :potential_reviewees_for, :min_rating, :max_rating, :can_self_review, to: :survey_task

  validate :reviewee_is_not_oneself
  validates :reviewee_id, uniqueness: { scope: [:reviewer_id, :survey_task_id],
    message: "A review has already been submitted."
  }

  scope :published, -> { where.not submission_id: nil }

  def published?
    submission_id.present?
  end

  def answers_with_blank_fallback
    answers.presence || survey_task.questions.map { |question| SurveyQuestionSubmission.new(survey_question: question, survey_reviewee_submission: self) }
  end

  def answer_for_question question
    answers.find_by(survey_question: question) || answers.build(survey_question: question)
  end

  private

    def reviewee_is_not_oneself
      if ( reviewee_id == reviewer_id ) && !can_self_review
        errors.add(:recipient, "is reviewing themselves")
      end
    end

    def reject_answers attributes
      attributes['rating'].blank? && attributes['comment'].blank?
    end
end
