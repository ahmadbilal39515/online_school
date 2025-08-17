class Progress::Reports::StudioPointsController < ApplicationController
  def show
    @report = StudioReport.new(studio: current_studio, viewer: current_user, start_date: params[:start_date], end_date: params[:end_date])
  end
end
