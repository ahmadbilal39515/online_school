Rails.application.config.middleware.use OmniAuth::Builder do
  provider(
    :auth0,
    Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :client),
    Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :secret),
    Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :domain),
    callback_path: "/auth/oauth2/callback",
    authorize_params: {
      scope: 'openid email profile'
    }
  )
end
