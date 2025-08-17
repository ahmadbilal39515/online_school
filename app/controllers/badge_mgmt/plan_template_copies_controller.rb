class BadgeMgmt::PlanTemplateCopiesController < ApplicationController
  before_action :set_plan, only: [:new]

  def new
  end

  def create
    @plan = PlanTemplateCloner.new(plan, current_user, copy_params).clone
    redirect_to [current_school, current_studio, :badge_mgmt, @plan], notice: "Badge Plan Template copied successfully"
  end

  private

    def set_plan
      @plan = plan
    end

    def plan
      @_plan ||= current_studio.plan_templates.find_by(random_id: params[:plan_template_id])
    end

    def copy_params
      params.require(:plan_template).permit(:name)
    end
end
