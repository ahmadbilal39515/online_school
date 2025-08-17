class Progress::Reports::StudentPointsController < ApplicationController
  def show
    @report = StudioReport.new(studio: current_studio, user: user, viewer: current_user, start_date: params[:start_date], end_date: params[:end_date])
  end

  private

    def user
      current_studio.students.find_by(random_id: params[:user])
    end
end
