class Progress::BadgeSubmissionsController < ApplicationController
  before_action :set_badge_submission, only: [:edit, :update, :destroy]

  def create
    @badge_submission = BadgeSubmission.new(badge_submission_params.merge(badge_assignment: badge_assignment))
    if @badge_submission.save!
      respond_to do |format|
        format.html { redirect_to [current_school, current_studio, :progress, user, badge] }
        format.js
      end
    end
  end

  def edit
  end

  def update
    @badge_submission.update(badge_submission_params)
  end

  def destroy
    authorize! :destroy, @badge_submission
    @badge_submission.destroy
    redirect_to [current_school, current_studio, :progress, @badge_submission.user, @badge_submission.badge]
  end

  private
    def set_badge_submission
      @badge_submission = BadgeSubmission.find_by(badge_assignment: badge_assignment)
    end

    def badge_assignment
      BadgeAssignment.find_by(badge: badge, badge_plan: user.badge_plans)
    end

    def badge
      @_badge ||= Badge.find_by(random_id: params[:badge_id])
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def badge_submission_params
      params.require(:badge_submission).permit(:content)
    end
end
