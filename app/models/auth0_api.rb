class Auth0Api
  include HTTParty
  base_uri "https://" + Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :domain)

  def create_user user_email, user_name, password
    body = {
      "connection": Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :connection),
      "email": user_email,
      "password": password.presence || SecureRandom.hex(4),
      "user_metadata": {
         "name": user_name
       }
    }

    HTTParty.post(Auth0Api.base_uri + "/api/v2/users",
      { headers: management_api_headers, body: body.to_json }
    )
  end

  def update_email user
    body = {
      "client_id": Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :client),
      "email": user.email,
      "connection": Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :connection)
    }

    HTTParty.patch(Auth0Api.base_uri + "/api/v2/users/#{CGI.escape(user.auth0_uid)}",
      { headers: management_api_headers, body: body.to_json }
    )
  end

  def update_password(email, new_password)
    body = {
      client_id: Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :client),
      email: email,
      password: new_password,
      connection: Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :connection)
    }

    HTTParty.post(Auth0Api.base_uri + "/dbconnections/change_password",
      headers: authentication_api_headers,
      body: body.to_json
    )
  end

  def get_user user
    HTTParty.get(Auth0Api.base_uri + "/api/v2/users/#{CGI.escape(user.auth0_uid)}",
      { headers: management_api_headers }
    )
  end

  def get_users
    HTTParty.get(Auth0Api.base_uri + "/api/v2/users",
      { headers: management_api_headers }
    )
  end

  def password_reset user_email
    body = {
      "client_id": Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :client),
      "email": user_email,
      "connection": Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :connection)
    }

    HTTParty.post(Auth0Api.base_uri + "/dbconnections/change_password",
      { headers: authentication_api_headers, body: body.to_json }
    )
  end

  def valid_password?(email, password)
    body = {
      grant_type: "http://auth0.com/oauth/grant-type/password-realm",
      username: email,
      password: password,
      client_id: Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :client),
      client_secret: Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :secret),
      audience: Auth0Api.base_uri + "/api/v2/",
      scope: "openid",
      realm: Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :connection) 
    }
  
    response = HTTParty.post(
      Auth0Api.base_uri + "/oauth/token",
      headers: { 'Content-Type': 'application/json' },
      body: body.to_json
    )
  
    response.code == 200
  end

  private

    def authorization_token
      authenticate.parsed_response["access_token"]
    end

    def authenticate
      headers = { 'content-type': 'application/json' }

      body = {
        "grant_type": "client_credentials",
        "client_id": Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :client),
        "client_secret": Rails.application.credentials.dig(Rails.env.to_sym, :auth0, :secret),
        "audience": Auth0Api.base_uri + "/api/v2/"
      }

      HTTParty.post(Auth0Api.base_uri + "/oauth/token", { headers: headers, body: body.to_json })
    end

    def authentication_api_headers
      { 'content-type': 'application/json' }
    end

    def management_api_headers
      {
        'content-type': 'application/json',
        'authorization': 'Bearer ' + authorization_token
      }
    end
end
