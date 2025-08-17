ActionMailer::Base.smtp_settings = {
  user_name:            'apikey',
  password:             Rails.application.credentials.dig(Rails.env.to_sym, :sendgrid, :api_key),
  domain:               'actonacademy.org',
  address:              'smtp.sendgrid.net',
  port:                 587,
  authentication:       'plain',
  enable_starttls_auto: true
}
