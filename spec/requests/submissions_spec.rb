# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Submissions', type: :request do
  let(:user) { create(:user, :student) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:challenge) { create(:challenge, studio: studio, school: school) }

  before do
    create(:school_enrollment, user: user, school: school)
    create(:studio_enrollment, studio: studio, school_enrollment: user.school_enrollments.first)
    log_in_as(user)
  end

  describe 'POST /submissions' do
    it 'can create a submission' do
      expect {
        post school_studio_progress_user_challenge_submissions_path(school, studio, user, challenge),
             params: { submission: { content: 'Vini, Vidi, Vici.' } }
      }.to change(Submission, :count).by(1)

      get school_studio_progress_user_challenge_path(school, studio, user, challenge)
      expect(response.body).to include('Vini, Vidi, Vici.')
    end
  end
end
