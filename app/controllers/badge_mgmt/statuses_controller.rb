class BadgeMgmt::StatusesController < BadgeMgmtController
  before_action :set_badge

  def show
  end

  def create
    update_status(@badge)
    redirect
  end

  private

    def set_badge
      @badge = Badge.find_by(random_id: params[:badge_id])
    end

    def badge_params
      params.require(:badge).permit(:status, :return_to)
    end

    def update_status badge
      return badge.publish if badge_params[:status] == "published"
      return badge.set_to_draft if badge_params[:status] == "draft"
      return badge.archive if badge_params[:status] == "archived"
      return badge.trash if badge_params[:status] == "trash" && badge.trashable?
    end

    def redirect
      return redirect_to [current_school, current_studio, :badge_mgmt, @badge]
      redirect_back fallback_location: current_studio_root_path
    end
end
