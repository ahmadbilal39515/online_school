class Public::Mentors::AcceptsController < ApplicationController
  def new
    redirect_to public_mentors_invite_accept_path(invite)
  end

  def show
    @invite = invite
    authorize! :show, @invite
  end

  def create
    authorize! :accept, invite

    @user = find_or_build_user_for_mentor
    if invite.accept(@user, params[:user][:password])
      login_as(@user)
      redirect_to school_studio_mentors_user_mentor_path(invite.school, invite.studio, invite.user, @user, mentor_welcome: true)
    end
  end

  private

    def user_params
      params.require(:user).permit(:email).merge({
        role: "mentor",
        first_name: invite.first_name,
        last_name: invite.last_name,
        nickname: invite.nickname
      })
    end

    def invite
      @_invite ||= MentorInvite.find_by(random_id: params[:invite_id])
    end

    def find_or_build_user_for_mentor
      User.find_by(email: [invite.mentor_email, user_params[:email]]) || User.new(user_params)
    end
end
