class ProfilesController < ApplicationController
  def show
    @user = User.find_by(random_id: params[:id])
  end
end
