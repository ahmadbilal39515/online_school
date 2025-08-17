class Progress::CouncilMembershipsController < ApplicationController
  before_action :set_user

  def create
    current_studio.council_memberships.create(user: @user)
    respond_to do |format|
      format.html { redirect_back fallback_location: current_studio_root_path }
      format.js { render "update" }
    end
  end

  def destroy
    current_studio.council_memberships.find_by(user: @user).destroy
    respond_to do |format|
      format.html { redirect_back fallback_location: current_studio_root_path }
      format.js { render "update" }
    end
  end

  private

    def set_user
      @user = User.find_by(random_id: params[:user_id])
      authorize! :update_council_membership, @user
    end
end
