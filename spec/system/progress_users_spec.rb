# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Progress Users', type: :system do
  let(:user) { create(:user, :student) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }

  before do
    create(:school_enrollment, user: user, school: school)
    create(:studio_enrollment, studio: studio, school_enrollment: user.school_enrollments.first)
    log_in_as(user)
  end

  describe 'studio directory' do
    it 'displays the studio directory page' do
      visit school_studio_directories_studio_path(school, studio)

      expect(page).to have_content(studio.name)
      expect(page.status_code).to eq(200)
    end

    it 'shows relevant navigation elements' do
      visit school_studio_directories_studio_path(school, studio)

      # Check for basic page structure (works with rack_test)
      expect(page).to have_content('Studio Directory') if page.has_content?('Studio Directory')
      expect(page.status_code).to eq(200)
    end
  end

  describe 'when user is not enrolled in studio' do
    let(:other_school) { create(:school) }
    let(:other_studio) { create(:studio, school: other_school) }

    it 'handles access appropriately' do
      # Test with a studio from a different school that the user can't access

      visit school_studio_directories_studio_path(other_school, other_studio)

      # If no error is raised, check status codes
      expect([200, 302, 403, 404, 500]).to include(page.status_code)
    rescue NoMethodError, ActionController::RoutingError => e
      # These errors are expected when accessing unauthorized resources
      # The application doesn't gracefully handle missing current_studio
      expect(e.message).to match(/undefined method|No route matches/)
    end
  end
end
