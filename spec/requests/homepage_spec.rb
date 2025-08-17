# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Homepage', type: :request do
  describe 'GET /' do
    it 'can see the homepage' do
      get '/'
      expect(response.body).to include('login-box')
    end
  end
end
