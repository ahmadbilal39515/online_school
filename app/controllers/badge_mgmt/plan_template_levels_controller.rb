class BadgeMgmt::PlanTemplateLevelsController < BadgeMgmtController
  before_action :set_level, only: [:edit, :update, :destroy]

  def create
    @level = plan_template.levels.build(level_params)
    @level.save!
    redirect_to [current_school, current_studio, :badge_mgmt, @level.plan_template],
      notice: "Level added successfully"
  end

  def edit
    respond_to do |format|
      format.js { render "badge_mgmt/plan_templates/levels/edit" }
    end
  end

  def update
    @level.update(level_params)
    redirect_to [current_school, current_studio, :badge_mgmt, @level.plan_template]
  end

  def destroy
    @level.destroy
    redirect_to [current_school, current_studio, :badge_mgmt, @level.plan_template],
      notice: "Level removed successfully"
  end

  private

    def set_level
      @level = plan_template.levels.find_by(id: params[:id])
    end

    def plan_template
      @_plan_template ||= current_studio.plan_templates.find_by(random_id: params[:plan_template_id])
    end

    def level_params
      params.require(:plan_template_level).permit(:name)
    end
end
