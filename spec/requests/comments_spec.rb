# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Comments', type: :request do
  let(:user) { create(:user, :student) }
  let(:host) { create(:user, :student) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:challenge) { create(:challenge, studio: studio, school: school) }
  let(:submission) { create(:submission, user: user, challenge: challenge) }

  before do
    create(:school_enrollment, user: user, school: school)
    create(:studio_enrollment, studio: studio, school_enrollment: user.school_enrollments.first)
    log_in_as(user)
  end

  describe 'POST /comments' do
    it 'can post a comment' do
      # Create a proper challenge with challengeable
      badge = create(:badge, studio: studio)
      milestone = create(:milestone, badge: badge)
      badge_task = build(:badge_task, milestone: milestone)
      challenge = build(:challenge, challengeable: badge_task, parent: milestone, school: school, studio: studio)
      challenge.save!

      expect {
        post school_studio_comments_path(school, studio),
             params: { comment: { content: 'Good one!', commentable_type: challenge.class.name,
                                  commentable_id: challenge.id, host_id: host.id } }
      }.to change(Comment, :count).by(1)

      get school_studio_progress_user_challenge_path(school, studio, host, challenge)
      expect(response.body).to include('Good one!')

      notification = Notification.last
      expect(notification).not_to be_nil
      expect(notification&.recipient).to eq(host)
    end
  end
end
