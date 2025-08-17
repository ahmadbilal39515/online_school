class Progress::HistoryLocksController < ApplicationController
  before_action :set_user

  def create
    @user.update! can_edit_history: false
    redirect_back fallback_location: current_studio_root_path
  end

  def destroy
    @user.update! can_edit_history: true
    redirect_back fallback_location: current_studio_root_path
  end

  private

    def set_user
      @user = User.find_by(random_id: params[:user_id])
      authorize! :lock_unlock_history, @user
    end
end
