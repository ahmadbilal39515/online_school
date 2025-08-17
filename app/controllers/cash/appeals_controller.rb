class Cash::AppealsController < ApplicationController
  def index
    @appeals = current_studio.pending_cash_transactions
  end

  def show
    @appeal = CashAppeal.find(params[:id])
  end

  def new
    @appeal = transaction.build_appeal(user: current_user)
  end

  def create
    @appeal = transaction.build_appeal(appeal_params)
    @appeal.save!
    redirect_to [current_school, current_studio, :cash, :appeals], notice: "Appeal added successfully."
  end

  private

    def transaction
      @_transaction ||= CashTransaction.find_by(studio: current_studio, id: params[:transaction_id])
    end

    def appeal_params
      params.require(:cash_appeal).permit(:comment).merge({ user: current_user, status: "in_review" })
    end
end
