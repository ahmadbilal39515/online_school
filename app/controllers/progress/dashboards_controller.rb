class Progress::DashboardsController < ApplicationController
  def show
    @dashboard = EagleMetricsDashboard.new(studio: current_studio, user: user, viewer: current_user)
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
