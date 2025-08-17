class BadgeMgmt::BadgeCopiesController < ApplicationController
  before_action :set_badge, only: [:new]

  def new
  end

  def create
    badge = find_badge

    if badge.nil?
      flash[:error] = "Badge not found."
      redirect_to school_studio_badge_mgmt_badge_path(current_school, current_studio)
      return
    end

    @badge = BadgeCloner.new(studio: studio, cloner: current_user, badge: badge, params: copy_params).clone

    redirect_school = current_user.super_admin? ? @badge.school : current_school
    redirect_studio = current_user.super_admin? ? @badge.studio : studio

    redirect_to [redirect_school, redirect_studio, :badge_mgmt, @badge], notice: "Badge copied successfully"
  end

  private

    def set_badge
      @badge = find_badge
    end

    def badge
      current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def find_badge
      if params[:view] == 'global_network' || current_user.super_admin?
        Badge.find_by(random_id: params[:badge_id])
      else
        current_studio.badges.find_by(random_id: params[:badge_id])
      end
    end

    def copy_params
      params.require(:badge).permit(:name, :studio_id, :category_id)
    end

    def studio
      Studio.find_by(id: copy_params[:studio_id]) || current_studio
    end
end
