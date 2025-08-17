class Progress::BadgePlans::YearsController < ApplicationController
  def show
    @badge_plan_facade = BadgePlanFacade.new(badge_plan, year)
  end

  private

    def badge_plan
      @_badge_plan = user.badge_plan_for(current_studio) || user.badge_plans.build(studio: current_studio)
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def year
      Year.find(params[:id])
    end
end
