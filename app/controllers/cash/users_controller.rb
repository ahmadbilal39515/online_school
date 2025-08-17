class Cash::UsersController < ApplicationController
  def index
    @users = current_studio.students.alphabetically
  end

  def show
    @cash_user = CashUserFacade.new(user, current_studio, params[:start_date], params[:end_date])
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:id])
    end
end
