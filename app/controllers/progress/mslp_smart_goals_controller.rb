class Progress::MslpSmartGoalsController < ApplicationController
  before_action :find_and_authorize_smart_goal, only: [:update, :destroy]

  def create
    challenge = current_studio.create_challenge new_smart_goal, { creator: current_user, due_date: due_date, status: "published", required: true }
    if challenge
      @smart_goal = challenge.challengeable
    end
  end

  def update
    @smart_goal.update_smart_goal_and_submission(smart_goal_params: smart_goal_params, submission_params: submission_params)
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def smart_goal_and_submission_params
      params.require(:smart_goal).permit( :smart_method_id,
        :due_date, :due_date_time, :start_at_value, :end_at_value, :value_achieved, :points_earned, :additional_answer )
    end

    def smart_goal_params
      smart_goal_and_submission_params.slice(:smart_method_id, :start_at_value, :end_at_value)
    end

    def submission_params
      smart_goal_and_submission_params.slice(:points_earned, :value_achieved, :additional_answer)
    end

    def due_date
      if smart_goal_and_submission_params[:due_date].present?
        Date.parse(smart_goal_and_submission_params[:due_date]).end_of_day
      end
    end

    def new_smart_goal
      SmartGoal.new(smart_goal_params)
    end

    def find_and_authorize_smart_goal
      challenge = user.challenges.find_by(random_id: params[:id])
      authorize! :edit, challenge
      @smart_goal = challenge.challengeable
    end
end
