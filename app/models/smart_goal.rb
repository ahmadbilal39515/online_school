class SmartGoal < ApplicationRecord
  include Challengeable
  attr_accessor :category_id, :initiator, :expected_due_date

  before_save :set_target_points

  belongs_to :smart_method
  has_one :smart_method_studio, through: :smart_method, source: :studio
  has_one :category, through: :smart_method

  delegate :name, :smart_methods, to: :category, prefix: true
  delegate :name, :structure, :verb_present_tense, :verb_past_tense,
           :unit_of_measure, :points_conversion, :description,
           :swap_verb_unit_order,
           :has_additional_question?, :additional_question, :is_additional_question_required?,
            to: :smart_method, prefix: true
  delegate :unit_of_measure, :unit_of_measure_plural, :additional_question_requirement, to: :smart_method
  delegate :points_earned, :value_achieved, :additional_answer, to: :submission
  delegate :studio, to: :challenge
  delegate :elementary?, to: :studio
  delegate :points_for, to: :tracker, prefix: true

  def name
    "#{ smart_method_name } (#{ due_date.strftime('%a %b %e') })"
  end

  def submission
    challenge.submissions.first || NoSubmission.new
  end

  def category
    super || Category.find_by(id: category_id)
  end

  def locked?
    due_date.present? && (Time.zone.now > due_date.end_of_day)
  end

  def status
    return "completed" if submission.value_achieved.present? && end_at_value.present? && (submission.value_achieved >= end_at_value)
    return "yellow" if (submission.value_achieved.presence || 0) > (start_at_value.presence || 0)
    return "overdue" if due_date < Time.current
    return "blue"
  end

  def update_smart_goal_and_submission smart_goal_params:, submission_params:
    SmartGoal.transaction do
      update!(smart_goal_params)
      update_submission(submission_params)
      challenge.touch
    end
  end

  def tracker
    @_tracker ||= TrackerFacade.new(creator, studio, creator, date: due_date.to_date.to_s)
  end

  def set_target_points
    self.points_target = calculate_target_points
  end

  def notifiable_path host:
    Rails.application.routes.url_helpers.school_studio_progress_user_tracker_daily_path(school, studio, host, date: due_date.to_date)
  end

  def calculate_earned_points
    points = (value_differential * smart_method_points_conversion).to_i
  end
  
  def value_differential
    return 0 if submission.value_achieved.nil?
    @_value_differential ||= submission.value_achieved - ( start_at_value.presence || 0 )
  end

  def should_touch_studio
    false
  end

  def should_touch_creator
    true
  end

  private

    def update_submission submission_params
      if submission.persisted?
        submission.update!(submission_params)
      else
        challenge.submissions.create!(submission_params.merge({ user: creator }))
      end

      update_submission_points
    end

    def update_submission_points
      points = 0
      if submission.value_achieved.present? && has_additional_answer_if_relevant?
        points = calculate_earned_points
      end
      submission.update_attribute :points_earned, points
    end

    def calculate_target_points
      if end_at_value.present? && smart_method_points_conversion > 0
        ( end_at_value - ( start_at_value.presence || 0 ) ) * smart_method_points_conversion
      else
        end_at_value
      end
    end

    def has_additional_answer_if_relevant?
      if smart_method_has_additional_question? && smart_method_is_additional_question_required?
        additional_answer.present?
      else
        true
      end
    end
end
