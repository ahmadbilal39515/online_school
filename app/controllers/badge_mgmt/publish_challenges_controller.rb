class BadgeMgmt::PublishChallengesController < ApplicationController
  before_action :set_milestone

  def create
    @milestone.challenges.draft.update_all(status: "published", status_changed_at: Time.now)
    redirect_to [current_school, current_studio, :badge_mgmt, badge]
  end

  def destroy
    @milestone.challenges.active.update_all(status: "draft", status_changed_at: Time.now)
    redirect_to [current_school, current_studio, :badge_mgmt, badge]
  end

  private

    def badge
      @_badge ||= current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def set_milestone
      @milestone = badge.milestones.unscoped.find(params[:milestone_id])
    end
end
