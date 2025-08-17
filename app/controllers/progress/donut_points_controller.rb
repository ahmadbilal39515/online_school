class Progress::DonutPointsController < ApplicationController
  before_action :set_donut_point, only: [:update, :destroy]

  def create
    @donut_point = DonutPoint.new(donut_point_params.merge({ user: user }))
    authorize! :create, @donut_point
    @donut_point.save
  end

  def update
    @donut_point.update(donut_point_params)
  end

  def destroy
    @donut_point.archive
  end

  private

    def set_donut_point
      @donut_point = DonutPoint.find(params[:id])
      authorize! :edit, @donut_point
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def donut_point_params
      params.require(:donut_point).permit( :position_x, :position_y, :zone, :content, :challenge_id )
    end
end
