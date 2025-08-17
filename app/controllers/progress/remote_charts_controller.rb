class Progress::RemoteChartsController < ApplicationController
  def create
    @dashboard = EagleMetricsDashboard.new(studio: current_studio, user: user, viewer: current_user)

    respond_to do |format|
      format.js { render get_render_from_chart }
    end
  end

  private
    def get_render_from_chart
      "progress/remote_charts/points_chart" if params[:chart] == "points-chart"
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
