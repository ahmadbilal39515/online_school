class Progress::BadgeLibrariesController < ApplicationController
  def show
    @badge_library = BadgeLibraryFacade.new(current_studio, user)
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
