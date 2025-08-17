class BadgeMgmt::BadgeGuideNotesController < BadgeMgmtController
  before_action :set_badge, only: [:show, :edit, :update]

  def show
  end

  def edit
  end

  def update
    @badge.update(badge_params)
    redirect_to [current_school, current_studio, :badge_mgmt, @badge, :guide_notes]
  end

  private

    def set_badge
      @badge = current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def badge_params
      params.require(:badge).permit(:guide_notes)
    end
end
