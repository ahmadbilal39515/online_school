class Progress::BadgeAssignmentsController < ApplicationController
  before_action :set_badge_assignment, only: [:edit, :update, :destroy]

  def create
    @assignment = find_or_create_assignment

    if @assignment.persisted?
      @assignment.reactivate_with_params(assignment_params)
    else
      @assignment.save!
    end

    redirect_back fallback_location: current_studio_root_path
  end

  def edit
  end

  def update
    if @assignment.is_placeholder? && find_badge_from_params
      @assignment.swap_placeholder_for_existing_badge(find_badge_from_params)
    else
      @assignment.update(assignment_params)
    end

    redirect_back fallback_location: current_studio_root_path
  end

  def destroy
    authorize! :destroy, @assignment
    @assignment.remove_from_badge_plan

    respond_to do |format|
      format.html { redirect_back fallback_location: current_studio_root_path }
      format.js { render "destroy" }
    end
  end

  private

    def set_badge_assignment
      @assignment = badge_plan.assignments.find(params[:id])
      authorize! :edit, @assignment
    end

    def find_or_create_assignment
      find_badge_from_params ||
      badge_plan.assignments.build(assignment_params.merge({ status: "in_progress" }))
    end

    def badge_plan
      @_badge_plan ||= user.badge_plans.find_by(plan_template: current_studio.plan_templates)
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def find_badge_from_params
      assignment_params[:badge_id].present? && badge_plan.assignments.find_by(badge_id: assignment_params[:badge_id])
    end

    def assignment_params
      params.require(:badge_assignment).permit(:badge_id, :session_id, :plan_template_level_id, :placeholder_category_id)
    end
end
