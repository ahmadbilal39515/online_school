class Admin::YearsController < AdminController
  before_action :set_year, only: [:update, :destroy]

  def create
    @year = Year.new(year_params)
    @year.save!
  end

  def update
    @year.update(year_params)
  end

  def destroy
    @year.archive
  end

  private

    def set_year
      @year = Year.find(params[:id])
    end

    def year_params
      params.require(:year).permit(:studio_id, :start_date, :end_date,
        sessions_attributes: [:id, :name, :start_date, :end_date, :_destroy])
    end
end
