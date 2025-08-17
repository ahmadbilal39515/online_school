class LogoutController < ApplicationController
  include LogoutHelper

  def logout
    reset_session
    redirect_to logout_url.to_s, flash: { goodbye: true }, allow_other_host: true
  end
end
