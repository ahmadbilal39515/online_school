class Progress::Tracker::DailiesController < ApplicationController
  def show
    @tracker = TrackerFacade.new(user, current_studio, current_user, date: params[:date], date_context: "daily")
    render "show_#{ current_studio.type }"
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
