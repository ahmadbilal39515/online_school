class Cash::Reports::AsksController < ApplicationController
  def show
    @report = CashStudioReport.new(current_studio, params[:start_date], params[:end_date])
  end
end
