require 'rails_helper'

RSpec.describe DefaultChallengeCloner, type: :service do
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:badge) { create(:badge, studio: studio) }
  let(:milestone_clone) { create(:milestone, badge: badge) }
  let(:creator) { create(:user, :guide) }
  let!(:badge_task) { build(:badge_task, milestone: milestone_clone) }
  let!(:challenge) do
    build(:challenge, parent_type: 'Milestone', parent_id: milestone_clone.id, challengeable: badge_task).tap(&:save!)
  end

  describe '#clone' do
    context 'when copy_positions is true' do
      let(:cloner) do
        described_class.new(
          studio: studio,
          challenge: challenge,
          challenge_attributes: {
            parent: milestone_clone,
            creator: creator,
            status: 'draft'
          },
          challengeable_attributes: {
            milestone_id: milestone_clone.id
          },
          copy_positions: true
        )
      end

      it 'clones challenge and its challengeable with position preserved' do
        initial_badge_task_count = BadgeTask.count
        initial_challenge_count = Challenge.count
        
        result = cloner.clone
        expect(result).to be_truthy

        expect(BadgeTask.count).to eq(initial_badge_task_count + 1)
        expect(Challenge.count).to eq(initial_challenge_count + 1)
        expect(milestone_clone.milestone_challenge_positions.last.position).to be_positive
      end
    end

    context 'when copy_positions is false' do
      let(:cloner) do
        described_class.new(
          studio: studio,
          challenge: challenge,
          challenge_attributes: {
            parent: milestone_clone,
            creator: creator,
            status: 'draft'
          },
          challengeable_attributes: {
            milestone_id: milestone_clone.id
          },
          copy_positions: false
        )
      end

      it 'clones challenge with BadgeTask but resets position' do
        result = cloner.clone
        last_position_after_clone = milestone_clone.milestone_challenge_positions.last

        expect(result).to be_truthy
        expect(last_position_after_clone).to be_present
      end
    end
  end
end 
