# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'New Schools', type: :request do
  let(:user) { create(:user, :super_admin) }
  let(:school) { create(:school) }

  before do
    log_in_as(user)
  end

  describe 'GET /school' do
    it 'can see new school page' do
      get school_path(school)
      expect(response.body).to include("👋 Welcome to Journey Tracker. Let's get started by adding your first Studio:")
    end
  end
end
