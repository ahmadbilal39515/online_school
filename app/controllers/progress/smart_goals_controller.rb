class Progress::SmartGoalsController < ApplicationController
  before_action :find_and_authorize_smart_goal, only: [:update, :destroy]

  def index
    redirect_to [current_school, current_studio, :progress, user, :tracker, :daily]
  end

  def new
    @smart_goal = new_smart_goal
    @smart_goal.initiator = current_user
    @smart_goal.expected_due_date = due_date
  end

  def create
    challenge = current_studio.create_challenge new_smart_goal, { creator: current_user, due_date: due_date, status: "published", required: true }
    if challenge
      @smart_goal = challenge.challengeable
    end
  end

  def update
    @smart_goal.update_smart_goal_and_submission(smart_goal_params: smart_goal_params, submission_params: submission_params)
  end

  def destroy
    @smart_goal.challenge.archive
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def category
      @_category ||= Category.find_by(id: params[:smart_goal][:category_id])
    end

    def smart_goal_and_submission_params
      params.require(:smart_goal).permit(
        :smart_method_id, :start_at_value, :end_at_value, :value_achieved,
        :additional_answer, :category_id, :due_date
      )
    end

    def smart_goal_params
      smart_goal_and_submission_params.slice(:smart_method_id, :start_at_value, :end_at_value).merge({ category_id: category.try(:id) })
    end

    def submission_params
      smart_goal_and_submission_params.slice(:value_achieved, :additional_answer)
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
