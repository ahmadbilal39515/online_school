class Progress::BadgePlanLocksController < ApplicationController
  before_action :set_badge_plan

  def create
    @badge_plan.update status: "locked"
    redirect_to school_studio_progress_user_badge_plan_path(@badge_plan.school, @badge_plan.studio, @badge_plan.user)
  end

  def destroy
    @badge_plan.update status: "unlocked"
    redirect_to school_studio_progress_user_badge_plan_path(@badge_plan.school, @badge_plan.studio, @badge_plan.user)
  end

  private

    def set_badge_plan
      @badge_plan = user.badge_plan_for(current_studio)
      authorize! :lock_unlock, @badge_plan
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def badge_plan_params
      params.require(:badge_plan).permit(:status)
    end
end
