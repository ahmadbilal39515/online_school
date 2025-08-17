class BadgeMgmt::MilestonesController < BadgeMgmtController
  before_action :set_milestone, only: [:show, :edit, :update, :destroy]

  def create
    @milestone = badge.milestones.build(milestone_params)
    @milestone.save
  end

  def edit
  end

  def update
    @milestone.update(milestone_params)
  end

  def destroy
    if @milestone.archived?
      @milestone.unarchive
    else
      @milestone.archive
      @milestone.remove_from_list
    end
  end

  private

    def badge
      @_badge ||= current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def set_milestone
      @milestone = badge.milestones.unscoped.find(params[:id])
    end

    def milestone_params
      params.require(:milestone).permit(:name,
        :description, :published_at, :archived_at, :position, :image, :purge_image)
    end
end
