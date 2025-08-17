# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Progress Users', type: :request do
  let(:user) { create(:user, :student) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }

  before do
    create(:school_enrollment, user: user, school: school)
    create(:studio_enrollment, studio: studio, school_enrollment: user.school_enrollments.first)
    log_in_as(user)
  end

  describe 'GET /directories/studio' do
    it 'can see the progress users page' do
      get school_studio_directories_studio_path(school, studio)
      expect(response.body).to include(studio.name)
    end
  end
end
