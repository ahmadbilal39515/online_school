class Progress::BadgeAssignments::LevelController < ApplicationController
  before_action :set_assignment

  def edit
  end

  def update
    @assignment.move_to_new_level(new_level) if  new_level != @assignment.plan_template_level
    redirect_to [current_school, current_studio, :progress, user, :badge_plan, :progress]
  end

  private

    def set_assignment
      @assignment = badge_plan.assignments.find(params[:badge_assignment_id])
    end

    def badge_plan
      @_badge_plan ||= user.badge_plans.find_by(plan_template: current_studio.plan_templates)
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def assignment_params
      params.require(:badge_assignment).permit(:plan_template_level_id)
    end

    def new_level
      badge_plan.levels.find_by(id: assignment_params[:plan_template_level_id])
    end
end
