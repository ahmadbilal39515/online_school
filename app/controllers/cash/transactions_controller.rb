class Cash::TransactionsController < ApplicationController
  before_action :set_transaction, only: [:show, :destroy]

  def show
  end

  def new
    if params[:commit].present?
      @transaction = CashTransaction.new(transaction_params.merge({ occasion: get_occasion_from_submit }))
    else
      @transaction = CashTransaction.new
    end
  end

  def create
    if create_transactions_from_to_ids
      redirect_to [current_school, current_studio, :cash, route_end], notice: "Transaction made successfully."
    else
      redirect_to [current_school, current_studio, :cash, route_end], alert: "Invalid Transaction."
    end
  end

  def destroy
    if params[:delete] == "true" && (authorize! :destroy, @transaction)
      @transaction.destroy!
      redirect_to [current_school, current_studio, :cash, route_end], notice: "Transaction deleted."
    else
      authorize! :undo, @transaction
      @transaction.undo(current_user)
      redirect_to [current_school, current_studio, :cash, route_end], notice: "Transaction undone."
    end
  end

  private

    def set_transaction
      @transaction = CashTransaction.find(params[:id])
    end

    def transaction_params
      params.require(:cash_transaction).permit(:amount,
        { to_ids: [] }, :to_ids, :for_id, :occasion, :comment
      ).merge({ from: current_user, studio: current_studio })
    end

    def get_occasion_from_submit
      params[:commit].parameterize
    end

    def create_transactions_from_to_ids
      CashTransaction.transaction do
        transaction_params[:to_ids].reject(&:empty?).map { |to_id| create_transaction(to_id) }
      end
    end

    def create_transaction to_id
      CashTransaction.create!(transaction_params.except(:to_ids).merge({ to_id: to_id }))
    end

    def route_end
      current_user.admin_role? ? :studio : Current.user
    end
end
