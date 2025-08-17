class SurveyTask < ApplicationRecord
  include Challengeable, Notifiable

  belongs_to :category, touch: true
  has_many :questions, -> { oldest }, class_name: "SurveyQuestion", inverse_of: :survey_task, dependent: :destroy
  has_many :reviewee_assignments, class_name: "SurveyRevieweeAssignment", dependent: :destroy
  has_many :assigned_reviewees, through: :reviewee_assignments, source: :user
  has_many :reviewee_submissions, class_name: "SurveyRevieweeSubmission", dependent: :destroy
  has_many :accepted_reviewee_submissions, -> { accepted }, class_name: "SurveyRevieweeSubmission"
  has_many :not_accepted_reviewee_submissions, -> { not_accepted }, class_name: "SurveyRevieweeSubmission"
  has_many :quality_scored_answers, through: :accepted_reviewee_submissions
  has_many :accepted_answers, through: :accepted_reviewee_submissions
  has_many :discarded_answers, through: :accepted_reviewee_submissions
  has_many :reviewable_answers, -> { reviewable }, through: :reviewee_submissions, source: :answers
  has_many :reviewees, -> { distinct }, through: :reviewee_submissions, as: :reviewee
  has_many :reviewers, -> { distinct }, through: :reviewee_submissions, as: :reviewer
  has_many :submittors, through: :submissions, class_name: "User"
  has_many :quality_scores, through: :accepted_answers
  has_one :quality_scoring_task, dependent: :destroy
  has_one :quality_scoring_challenge, through: :quality_scoring_task, source: :challenge
  scope :published, -> {joins(:challenge).merge(Challenge.published)}
  scope :by_due_date, -> {joins(:challenge).order("challenges.due_date desc")}

  accepts_nested_attributes_for :questions, reject_if: :all_blank, allow_destroy: true

  validates :reviewee_group_type, inclusion: ["everyone", "students", "guides", "specific"]

  delegate :closed?, :pending_quality_scorers, :due_date, to: :quality_scoring_task, prefix: true
  delegate :quality_scorers, :pending_quality_scorers, to: :quality_scoring_task

  def survey_status
    return "draft" if draft?
    return "survey_open" if open?
    return "survey_closed" if results_reviewed_at.nil?
    return "in_quality_scoring" if pending_quality_scoring?
    return "results_distributed" if results_published?
  end

  def potential_reviewees_for user
    pr = all_potential_reviewees - reviewee_submissions_by_reviewer(user).map(&:reviewee)
    pr = pr - [user] unless can_self_review
    return pr.sort_by(&:name)
  end

  def all_potential_reviewees
    assigned_reviewees.presence || reviewee_group
  end

  def all_potential_reviewers
    assignees.presence || studio.students.alphabetically
  end

  def reviewee_submissions_by_reviewer reviewer
    reviewee_submissions.where(reviewer: reviewer)
  end

  def participants
    @_participants ||= User.where(id: reviewers + reviewees).alphabetically
  end

  def open?
    closed_at.nil?
  end

  def pending_guide_review?
    results_reviewed_at.nil?
  end

  def pending_quality_scoring?
    has_quality_scoring && results_reviewed_at.present? && !quality_scoring_task_closed?
  end

  def results_published?
    ( has_quality_scoring && quality_scoring_task_closed? ) ||
    ( !has_quality_scoring && results_reviewed_at.present? )
  end

  def show_template
    "surveys/show"
  end

  def find_or_build_quality_scoring_task
    quality_scoring_task.presence || build_quality_scoring_task
  end

  def update_quality_scoring_task has_quality_scoring, challengeable_params, challenge_params
    return quality_scoring_task.destroy if !has_quality_scoring && quality_scoring_task

    if quality_scoring_task
      studio.update_challenge quality_scoring_task, challengeable_params, challenge_params
    else
      studio.create_challenge build_quality_scoring_task(challengeable_params), challenge_params
    end
  end

  def avg_rating_received_for user
    ratings = distributable_answers_for(user).pluck(:rating).compact
    return 0 unless ratings.present?
    ratings.instance_eval { reduce(:+) / size.to_f }
  end

  def sum_quality_score_for user
    return nil unless quality_scoring_task && answers_by(user).present?
    quality_scores_for(user).inject(0){ |sum, x| sum + x }
  end

  def reviews_accepted_written_by user
    accepted_reviewee_submissions.where(reviewer: user)
  end

  def reviews_pending_written_by user
    not_accepted_reviewee_submissions.where(reviewer: user)
  end

  def reviews_written_by user
    reviewee_submissions.where(reviewer: user)
  end

  def reviews_accepted_received_for user
    accepted_reviewee_submissions.where(reviewee: user)
  end

  def reviews_pending_received_for user
    not_accepted_reviewee_submissions.where(reviewee: user)
  end

  def reviews_received_for user
    reviewee_submissions.where(reviewee: user)
  end

  def distributable_answers_for user
    SurveyQuestionSubmission.where(id: questions.map { |q| q.distributable_answers_for(user: user) }.flatten)
  end

  def distributable_reviews_for user
    distributable_answers_for(user).map(&:survey_reviewee_submission).uniq
  end

  def allows_for_submission_content?
    false
  end

  def cloner_class
    SurveyChallengeCloner
  end

  def submission_undo submission
    Submission.transaction do
      SurveyRevieweeSubmission.where(submission: submission).update_all(submission_id: nil)
      submission.destroy
    end
  end

  def local_archive_procedures
    quality_scoring_task.archive if quality_scoring_task
  end

  def update_status survey_params:, quality_scoring_params:
    update(survey_params)
    quality_scoring_task.update(quality_scoring_params) if quality_scoring_task && quality_scoring_params.present?
    quality_scoring_task.create_quality_scoring_now_open_notifications if quality_scoring_task && pending_quality_scoring? && quality_scoring_task.notifications.where(custom_occasion: "open").empty?
    create_results_published_notifications if results_published? && notifications.where(custom_occasion: "results_published").empty?
  end

  def notifiable_path
    Rails.application.routes.url_helpers.school_studio_surveys_challenge_result_path(school, studio, self, Current.user)
  end

  def skip_notify_myself_validation
    true
  end

  def allows_peer_approvals
    false
  end

  private

    def answers_by user
      SurveyQuestionSubmission.where(id: reviews_accepted_written_by(user).map(&:answers).flatten).includes(:quality_scores)
    end

    def quality_scores_for user
      scores = []
      answers_by(user).each do |answer|
        scores_for_answer = answer.quality_scores.pluck(:score)
        scores << scores_for_answer.instance_eval { reduce(:+) / size.to_f } if scores_for_answer.present?
      end
      return scores
    end

    def reviewee_group
      case reviewee_group_type
      when "students"
        studio.students.alphabetically
      when "guides"
        studio.faculty.alphabetically
      when "everyone"
        studio.everyone.alphabetically
      else
        studio.everyone.alphabetically
      end
    end

    def skip_notifications_on_create
      true
    end

    def create_results_published_notifications
      User.where(id: reviewers + reviewees).map { |u| Notification.create!(recipient: u, triggerer: Current.user, notifiable: self, custom_occasion: "results_published") }
    end
end
