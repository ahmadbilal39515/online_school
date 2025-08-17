class Cash::ReasonsController < AdminController
  before_action :set_reason, only: [:edit, :update, :destroy]

  def index
    if params[:archived].present?
      @reasons = current_studio.cash_transaction_reasons.newest.archived
    else
      @reasons = current_studio.cash_transaction_reasons.newest.active
    end
  end

  def new
    @reason = CashTransactionReason.new
  end

  def create
    @reason = current_studio.cash_transaction_reasons.build(reason_params.merge({ status: "published" }))
    if @reason.save!
      redirect_to [current_school, current_studio, :cash, :reasons], notice: "Reason added successfully"
    else
      render "new"
    end
  end

  def edit
  end

  def update
    @reason.update(reason_params)
    redirect_to [current_school, current_studio, :cash, :reasons], notice: "Reason updated successfully"
  end

  def destroy
    if @reason.archived?
      @reason.unarchive
      redirect_to school_studio_cash_reasons_path(current_school, current_studio, archived: true), notice: "Reason unarchived successfully"
    else
      @reason.archive
      redirect_to school_studio_cash_reasons_path(current_school, current_studio), notice: "Reason archived successfully"
    end
  end

  private

    def set_reason
      @reason = current_studio.cash_transaction_reasons.find_by(random_id: params[:id])
    end

    def reason_params
      params.require(:cash_transaction_reason).permit(:description, :occasion, :is_reportable, :is_council_only)
    end
end
