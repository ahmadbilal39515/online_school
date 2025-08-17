module AuthenticationHelpers
  def log_in_as(user_or_name)
    user = user_or_name.is_a?(String) ? users(user_or_name) : user_or_name
    
    # Ensure user has required associations for authentication
    ensure_user_has_school_enrollment(user)
    
    set_mock_auth(user)
    log_in_action
  end

  def log_out
    session[:useruid] = nil
  end

  def ensure_user_signed_agreement(user)
    user.create_access_and_use_agreement(signed: true) unless user.access_and_use_agreement&.signed?
  end

  def ensure_user_has_school_enrollment(user)
    return if user.school_enrollments.any?
    
    school = create(:school)
    create(:school_enrollment, user: user, school: school)
  end

  private

  def set_mock_auth(user)
    OmniAuth.config.mock_auth[:auth0] = OmniAuth::AuthHash.new({ 'uid' => user.auth0_uid })
  end

  def log_in_action
    case RSpec.current_example.metadata[:type]
    when :system, :feature
      visit '/auth/oauth2/callback'
    else
      get '/auth/oauth2/callback'
    end
  end
end

RSpec.configure do |config|
  config.include AuthenticationHelpers
end 
