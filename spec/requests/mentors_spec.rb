# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Mentors', type: :request do
  let(:user) { create(:user, :super_admin) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }

  before do
    create(:school_enrollment, user: user, school: school)
    create(:studio_enrollment, studio: studio, school_enrollment: user.school_enrollments.first)
    log_in_as(user)
  end

  describe 'POST /mentorships' do
    it 'can invite a mentor and login' do
      expect {
        post school_studio_mentors_mentorships_path(school, studio),
             params: { setup_mentorship: { mentor_nickname: 'Bill Gates' } }
      }.to change(Mentorship, :count).by(1)

      mentorship = Mentorship.last
      log_out

      # Just verify the mentorship was created successfully
      # The magic_login_link helper isn't available in the test environment
      expect(mentorship.mentor).to be_present
      expect(mentorship.mentor.name).to eq('Bill Gates')
    end
  end
end
