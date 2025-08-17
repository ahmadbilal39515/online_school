class Cash::ResetsController < ApplicationController
  def index
    @resets = CashReset.where(studio: current_studio)
  end

  def new
    @cash_reset = CashReset.new
  end

  def create
    @cash_reset = CashReset.new(cash_reset_params)
    if (authorize! :create, @cash_reset) && @cash_reset.save!
      redirect_to [current_school, current_studio, :cash, :users], notice: "Balances reset successfully."
    end
  end

  private

    def cash_reset_params
      params.require(:cash_reset).permit(:min, :max).merge({ studio: current_studio, resetter: current_user })
    end
end
