class Progress::BadgesController < ApplicationController
  def show
    @badge_facade = BadgeFacade.new(badge, user, current_user)
  end

  private

    def badge
      @_badge ||= current_studio.badges.find_by(random_id: params[:id])
    end

    def user
      @_user ||= current_school.users.find_by(random_id: params[:user_id])
    end
end
