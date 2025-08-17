# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Badge Management Sorting', type: :request do
  let(:admin_user) { create(:user, :super_admin) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:badge_model) { create(:badge, studio: studio) }
  let(:milestone1) { create(:milestone, badge: badge_model) }
  let(:milestone2) { create(:milestone, badge: badge_model) }

  before do
    # Create proper challengeables
    badge_task1 = build(:badge_task, milestone: milestone1)
    badge_task2 = build(:badge_task, milestone: milestone1)

    @launch = build(:challenge, challengeable: badge_task1, parent: milestone1, school: school, studio: studio)
    @badge = build(:challenge, challengeable: badge_task2, parent: milestone1, school: school, studio: studio)

    @badge.save!
    @launch.save!

    milestone1.milestone_challenge_positions.destroy_all
    @launch_position = create(:milestone_challenge_position, milestone: milestone1, challengeable: badge_task1,
                                                             position: 2)
    @badge_position = create(:milestone_challenge_position, milestone: milestone1, challengeable: badge_task2,
                                                            position: 2)
    @badge_id = @badge.id

    create(:school_enrollment, user: admin_user, school: school)
    log_in_as(admin_user)
  end

  describe 'PATCH /badge_milestone_sorting' do
    it 'moves a challenge to a different position within the same milestone' do
      patch school_studio_badge_mgmt_badge_milestone_sorting_path(
        school_id: school.id,
        studio_id: studio.id,
        badge_id: @badge_id,
        milestone_id: milestone1.id,
        id: @launch.random_id
      ), params: {
        badge_task: {
          from_milestone_id: milestone1.id,
          milestone_id: milestone1.id,
          position: 1
        }
      }, as: :json

      expect(response).to be_successful

      @launch_position.reload
      expect(@launch_position.position).to eq(1)
    end

    it 'moves a challenge to a different milestone' do
      patch school_studio_badge_mgmt_badge_milestone_sorting_path(
        school_id: school.id,
        studio_id: studio.id,
        badge_id: @badge_id,
        milestone_id: milestone1.id,
        id: @badge.random_id
      ), params: {
        badge_task: {
          from_milestone_id: milestone1.id,
          milestone_id: milestone2.id,
          position: 1
        }
      }, as: :json

      expect(response).to be_successful

      # Find the updated position record
      updated_position = MilestoneChallengePosition.find_by(challengeable: @badge.challengeable)
      expect(updated_position.milestone_id).to eq(milestone2.id)
      expect(updated_position.position).to eq(1)
    end

    it 'handles invalid milestone gracefully' do
      # Test with invalid milestone_id to ensure error handling
      patch school_studio_badge_mgmt_badge_milestone_sorting_path(
        school_id: school.id,
        studio_id: studio.id,
        badge_id: @badge_id,
        milestone_id: 0,
        id: @badge.random_id
      ), params: {
        badge_task: {
          from_milestone_id: 0,
          milestone_id: milestone1.id,
          position: 1
        }
      }, as: :json

      # Expect some kind of error response (could be redirect or error status)
      expect(response.status).to be >= 400
    end
  end
end
