class Progress::Reports::StudentSmartGoalsController < ApplicationController
  def show
    @report = StudioReport.new(studio: current_studio, viewer: current_user,
      start_date: params[:start_date], end_date: params[:end_date],
      smart_method: smart_method, user: user
    )
  end

  private

    def smart_method
      current_studio.active_smart_methods.find_by(id: params[:smart_method])
    end

    def user
      current_studio.students.find_by(random_id: params[:user])
    end
end
