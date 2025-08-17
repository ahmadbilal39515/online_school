class Progress::BadgeReviewsController < ApplicationController
  def create
    badge_assignment.update(badge_review_params)
    redirect_to [current_school, current_studio, :progress, user, badge]
  end

  private

    def badge_review_params
      { status: "in_review", status_changed_at: Time.now, submitted_at: Time.now }
    end

    def badge_assignment
      @_badge_assignment ||= badge.assignments.find_by(badge_plan: user.badge_plans)
    end

    def badge
      @_badge ||= Badge.find_by(random_id: params[:badge_id])
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
