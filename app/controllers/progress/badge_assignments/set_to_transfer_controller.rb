class Progress::BadgeAssignments::SetToTransferController < ApplicationController
  before_action :set_assignment

  def create
    @assignment.update(status: "transfer")
    redirect_back fallback_location: current_studio_root_path
  end

  private

    def set_assignment
      @assignment = badge_plan.assignments.find(params[:badge_assignment_id])
      authorize! :set_to_transfer, @assignment
    end

    def badge_plan
      @_badge_plan ||= user.badge_plans.find_by(plan_template: current_studio.plan_templates)
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
