class Progress::MslpSmartGoalsRowsController < ApplicationController
  def new
    @smart_goal_row = SmartGoalRow.new(smart_goal_row_params)

    respond_to do |format|
      format.js {
        render "progress/smart_goals/mslp_category_chooser" and return if params[:undo]
        render "progress/smart_goals/mslp_smart_method_chooser"
      }
    end
  end

  def create
    @smart_goal_row = SmartGoalRow.new(smart_goal_row_params)

    if @smart_goal_row.save
      @tracker = @smart_goal_row.tracker
      respond_to do |format|
        format.js { render "progress/smart_goals/add_smart_goals_row" }
      end
    end
  end

  def destroy
    @smart_goal_row = SmartGoalRow.find_by(id: params[:id])
    @smart_goal_row.destroy

    respond_to do |format|
      format.js { render "progress/smart_goals/destroy_smart_goals_row" }
    end
  end

  private

    def smart_goal_row_params
      params.require(:smart_goal_row).permit(:category_id, :smart_method_id, :date).merge({ user: user })
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
