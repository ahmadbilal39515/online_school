class Mentors::UsersController < ApplicationController
  before_action :redirect_to_my_page, only: :show

  def index
    @users = current_studio.students.alphabetically.includes(:mentorships_as_mentee)
  end

  def show
    @user = user
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:id])
    end

    def redirect_to_my_page
      redirect_to [current_school, current_studio, :mentors, :me] if current_user == user
    end
end
