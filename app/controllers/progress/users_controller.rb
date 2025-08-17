class Progress::UsersController < ApplicationController
  before_action :set_user, only: [:edit, :update, :destroy]

  def index
    redirect_to root_path
  end

  private

    def set_user
      @user = User.find_by(random_id: params[:id])
    end

    def user_params
      params.require(:user).permit(:first_name,
        :last_name, :email, :avatar, :role, :notes, :birth_date
      )
    end
end
