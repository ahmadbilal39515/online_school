class Cash::StudiosController < ApplicationController
  def show
    @transactions = CashStudioReport.new(current_studio, params[:start_date], params[:end_date]).transactions
  end
end
