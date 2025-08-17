class BadgeMgmt::MilestoneCopiesController < ApplicationController
  before_action :set_milestone, only: [:new]

  def new
  end

  def create
    @milestone = MilestoneCloner.new(current_user, milestone, copy_params).clone
    redirect_to [current_school, @milestone.studio, :badge_mgmt, @milestone.badge]
  end

  private

    def set_milestone
      @milestone = milestone
    end

    def milestone
      badge.milestones.find_by(id: params[:milestone_id])
    end

    def badge
      current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def copy_params
      params.require(:milestone).permit(:name, :badge_id, :position, :minutes_difference, :hours_difference)
    end
end
