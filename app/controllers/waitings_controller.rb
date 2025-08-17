class WaitingsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def show
  end

  def update
    respond_to do |format|
      format.json { render json: ({studios: current_school.active_studios.size, last_studio_id: current_school.active_studios.last.try(:random_id)}).to_json }
    end
  end
end