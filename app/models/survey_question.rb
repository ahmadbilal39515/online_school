class SurveyQuestion < ApplicationRecord
  include Orderable

  belongs_to :survey_task

  has_many :answers, class_name: "SurveyQuestionSubmission", dependent: :destroy
  has_many :accepted_answers, -> { accepted }, class_name: "SurveyQuestionSubmission"
  has_many :quality_scored_answers, -> { quality_scored }, class_name: "SurveyQuestionSubmission"
  has_many :discarded_answers, -> { discarded }, class_name: "SurveyQuestionSubmission"

  validates :content, presence: true
  validates :rating, :comment, inclusion: { in: ["required", "optional", "none"] }

  delegate :has_quality_scoring, :quality_scores, to: :survey_task, prefix: true

  def distributable_answers_for user:
    distributable_answers.joins(:survey_reviewee_submission).where("survey_reviewee_submissions.reviewee_id = ?", user.id)
  end

  def avg_rating_received_for user:
    ratings = distributable_answers_for(user: user).pluck(:rating).compact
    ratings.instance_eval { reduce(:+) / size.to_f } if ratings.present?
  end

  private

    def distributable_answers
      if survey_task_has_quality_scoring && survey_task_quality_scores.present?
        quality_scored_answers
      else
        accepted_answers
      end
    end
end
