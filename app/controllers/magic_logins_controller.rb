class MagicLoginsController < ApplicationController
  def show
    if params[:token].present? && User.find_by(login_token: params[:token])
      reset_session
      session[:magic_login] = params[:token]
      redirect_to current_school
    else
      redirect_to root_path
    end
  end
end
