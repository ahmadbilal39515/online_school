class BadgeMgmt::ReviewsController < BadgeMgmtController
  before_action :set_badge_assignment, only: :update

  def index
    @badge_assignments = current_studio.badge_assignments_pending_review.includes(:user, :badge, :peer_reviews).sort_by(&:peer_review_ratio).reverse!
  end

  def update
    if @badge_assignment.update(badge_assignment_params)
      @badge_assignment.send_review_notifications
      redirect_to school_studio_badge_mgmt_reviews_path(current_school, current_studio), notice: "Badge status updated successfully."
    end
  end

  private

    def set_badge_assignment
      @badge_assignment = BadgeAssignment.find(params[:id])
    end

    def badge_assignment_params
      params.require(:badge_assignment).permit(:status).merge(
        { approver: current_user, status_changed_at: Time.now }
      )
    end
end
