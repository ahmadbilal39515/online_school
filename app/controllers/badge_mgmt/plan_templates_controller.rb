class BadgeMgmt::PlanTemplatesController < BadgeMgmtController
  before_action :set_plan_template, only: [:show, :edit, :update, :destroy]

  def index
    if params[:archived].present?
      @plan_templates = current_studio.plan_templates.includes(:subscribers).archived.recently_edited
    else
      @plan_templates = current_studio.plan_templates.includes(:subscribers).published_and_draft.recently_edited
    end
  end

  def show
  end

  def new
    @plan_template = current_studio.plan_templates.build
  end

  def create
    @plan_template = current_studio.plan_templates.build plan_template_params.merge({ creator: current_user, status: "published" })
    if @plan_template.save!
      redirect_to [current_school, current_studio, :badge_mgmt, @plan_template],
        notice: "Plan Template added successfully"
    else
      render "new"
    end
  end

  def edit
  end

  def update
    @plan_template.update(plan_template_params)
    redirect_to [current_school, current_studio, :badge_mgmt, @plan_template], notice: "Plan Template updated successfully"
  end

  def destroy
    if @plan_template.archived?
      @plan_template.unarchive
      redirect_to [current_school, current_studio, :badge_mgmt, :plan_templates], notice: "Plan Template unarchived successfully"
    else
      @plan_template.archive
      redirect_to [current_school, current_studio, :badge_mgmt, :plan_templates, archived: true], notice: "Plan Template archived successfully"
    end
  end

  private

    def set_plan_template
      @plan_template ||= current_studio.plan_templates.find_by(random_id: params[:id])
    end

    def plan_template_params
      params.require(:plan_template).permit(:name, :is_default, :badge_size)
    end
end
