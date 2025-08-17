class Admin::PasswordResetsController < AdminController
  def create
    if Auth0Api.new.password_reset(user.email)
      redirect_to [:edit, current_school, current_studio, :admin, user], notice: "Reset password link sent."
    else
      redirect_to [:edit, current_school, current_studio, :admin, user], error: "There was an error. Please try again."
    end
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end
end
