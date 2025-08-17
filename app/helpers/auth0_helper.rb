module Auth0Helper
  def user_signed_in?
    current_user.active?
  end

  def authenticate_user!
    unless user_signed_in?
      reset_session
      redirect_to root_path, alert: "Please log in before continuing."
    end
  end

  def current_user
    return current_user_override if ( Rails.env.development? && current_user_override.present? )
    @_current_user ||= user_from_session || NoUser.new
  end

  def state_meta_tag
    state = SecureRandom.hex(24)
    session['omniauth.state'] = state

    tag('meta', name: 'state', content: state)
  end

  def user_from_session
    return User.find_by(auth0_uid: session[:useruid]) if session[:useruid]
    return User.find_by(login_token: session[:magic_login]) if session[:magic_login]
  end

  private
    def current_user_override
      # @_user_override ||= User.find_by(random_id: "03bec53f")
    end
end
