class Cash::AppealReviewsController < ApplicationController
  before_action :set_appeal

  def create
    @appeal.update_appeal_status(appeal_params, current_user)
    redirect_to [current_school, current_studio, :cash, :appeals]
  end

  private

    def set_appeal
      @appeal = CashAppeal.find(params[:appeal_id])
      authorize! :review, @appeal
    end

    def appeal_params
      params.require(:cash_appeal).permit(:review_comment, :status).merge({ reviewer: current_user, status_changed_at: Time.current })
    end
end
