class QualityScoringTask < ApplicationRecord
  include Challengeable, Notifiable

  belongs_to :survey_task
  has_one :category, through: :survey_task
  has_many :accepted_answers, through: :survey_task
  has_many :quality_scores, through: :accepted_answers
  has_many :quality_scorers, -> { distinct }, through: :quality_scores, source: :reviewer

  delegate :pending_guide_review?, to: :survey_task, prefix: true
  delegate :survey_status, :min_rating, :max_rating, to: :survey_task

  def name
    "Quality Scoring: " + survey_task.name
  end

  def description
    ""
  end

  def open?
    survey_task.pending_quality_scoring?
  end

  def closed?
    closed_at.present?
  end

  def show_template
    "quality_scorings/show"
  end

  def quality_scores_by user
    accepted_answers.map { |answer| quality_scores.detect { |score| score.survey_question_submission == answer && score.reviewer_id == user.id } || answer.quality_scores.build(reviewer: user) }
  end

  def pending_quality_scorers
    assignees - quality_scorers
  end

  def copiable?
    false
  end

  def editable?
    false
  end

  def create_quality_scoring_now_open_notifications
    assignees.map { |assignee| Notification.create!(recipient: assignee, triggerer: Current.user, notifiable: self, custom_occasion: "open") }
  end

  def skip_notifications_on_create
    true
  end

  def skip_notify_myself_validation
    true
  end

  def notifiable_path
    Rails.application.routes.url_helpers.school_studio_progress_user_challenge_path(school, studio, Current.user, self)
  end
end
