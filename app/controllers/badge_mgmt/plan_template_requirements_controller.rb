class BadgeMgmt::PlanTemplateRequirementsController < BadgeMgmtController
  before_action :set_requirement, only: [:edit, :destroy]

  def create
    @requirement = plan_template.requirements.build(requirement_params)
    if @requirement.save
      redirect_to [current_school, current_studio, :badge_mgmt, @requirement.plan_template],
        notice: "Requirement added successfully"
    else
      redirect_to [current_school, current_studio, :badge_mgmt, @requirement.plan_template],
        flash: { error: "There was an error, please try again." }
    end
  end

  def edit
    respond_to do |format|
      format.js { render "badge_mgmt/plan_templates/requirements/edit" }
    end
  end

  def destroy
    @requirement.destroy
    redirect_to [current_school, current_studio, :badge_mgmt, @requirement.plan_template],
      notice: "Category removed successfully"
  end

  private

    def set_requirement
      @requirement = plan_template.requirements.find_by(id: params[:id])
    end

    def plan_template
      @_plan_template ||= current_studio.plan_templates.find_by(random_id: params[:plan_template_id])
    end

    def requirement_params
      params.require(:plan_template_requirement).permit(:category_id)
    end
end
