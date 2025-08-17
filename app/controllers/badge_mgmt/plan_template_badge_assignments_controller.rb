class BadgeMgmt::PlanTemplateBadgeAssignmentsController < BadgeMgmtController
  before_action :set_badge_assignment, only: [:edit, :update, :destroy]

  def create
    @assignment = plan_template.assignments.build(assignment_params)
    @assignment.save!

    respond_to do |format|
      format.html { redirect_to [current_school, current_studio, :badge_mgmt, plan_template] }
      format.js { render "badge_mgmt/plan_templates/assignments/create" }
    end
  end

  def destroy
    @assignment.destroy
    respond_to do |format|
      format.html { redirect_to [current_school, current_studio, :badge_mgmt, plan_template] }
      format.js { render "badge_mgmt/plan_templates/assignments/destroy" }
    end
  end

  private

    def set_badge_assignment
      @assignment = plan_template.assignments.find(params[:id])
    end

    def plan_template
      @_plan_template ||= current_studio.plan_templates.find_by(random_id: params[:plan_template_id])
    end

    def assignment_params
      params.require(:plan_template_badge_assignment).permit(:plan_template_level_id, :category_id, :badge_id)
    end
end
