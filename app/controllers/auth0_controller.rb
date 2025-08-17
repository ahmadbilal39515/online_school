class Auth0Controller < ApplicationController
  def callback
    session[:useruid] = request.env["omniauth.auth"]["uid"]

    if user_from_session
      redirect_to root_path
    else
      redirect_to root_path, flash: { error: "There was an error, please try again." }
    end
  end

  def failure
    @error_type = request.params['error_type']
    @error_msg = request.params['error_msg']

    redirect_to root_path, flash: { error: "There was an error, please try again." }
  end
end
