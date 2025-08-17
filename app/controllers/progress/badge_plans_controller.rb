class Progress::BadgePlansController < ApplicationController
  include BadgePlanHelper
  before_action :set_and_authorize_badge_plan, only: [:edit, :update]

  def show
    default_badge_plan_view_for(badge_plan)
  end

  def create
    @badge_plan = user.badge_plans.build(badge_plan_params.merge({ status: "unlocked" }))
    if @badge_plan.save!
      @badge_plan.sync_with_plan_template
      default_badge_plan_view_for(@badge_plan)
    else
      render "show"
    end
  end

  def edit
  end

  def update
    @badge_plan.update_and_sync_with_plan_template(badge_plan_params)
    default_badge_plan_view_for(@badge_plan)
  end

  private

    def set_and_authorize_badge_plan
      @badge_plan = badge_plan
      authorize! :edit, @badge_plan
    end

    def badge_plan
      @_badge_plan = user.badge_plan_for(current_studio) || user.badge_plans.build(studio: current_studio)
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def badge_plan_params
      params.require(:badge_plan).permit(:plan_template_id,
        :number_of_years, :start_year_id, :default_view
      )
    end
end
