class Public::Mentors::InvitesController < ApplicationController
  def show
    @invite = MentorInvite.find_by(random_id: params[:id])
    authorize! :show, @invite
  end
end
