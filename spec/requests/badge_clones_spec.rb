# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Badge Clones', type: :request do
  let(:user) { create(:user, :super_admin) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let!(:badge) { create(:badge, studio: studio) }

  before do
    create(:school_enrollment, user: user, school: school)
    log_in_as(user)
  end

  describe 'POST /badge_copy' do
    it 'can clone a badge' do
      initial_count = Badge.count
      
      post school_studio_badge_mgmt_badge_copy_path(school, studio, badge),
           params: { badge: { name: 'Copy of Flying 1' } }

      expect(Badge.count).to eq(initial_count + 1)

      get school_studio_badge_mgmt_badge_path(school, studio, Badge.last)
      expect(response.body).to include('Copy of Flying 1')
    end
  end
end
