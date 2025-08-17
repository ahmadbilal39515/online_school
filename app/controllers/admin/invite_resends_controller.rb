class Admin::InviteResendsController < AdminController
  def create
    if user.resend_invite
      NotificationsMailer.welcome_to_jt(user).deliver_later
      redirect_to [:edit, current_school, current_studio, :admin, user], notice: "Invite Resent."
    else
      redirect_to [:edit, current_school, current_studio, :admin, user], error: "There was an error. Please try again."
    end
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
