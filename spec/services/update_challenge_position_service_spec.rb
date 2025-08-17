# frozen_string_literal: true

require 'rails_helper'

RSpec.describe UpdateChallengePositionService, type: :service do
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:badge) { create(:badge, studio: studio) }
  let(:milestone1) { create(:milestone, badge: badge, position: 1) }
  let(:milestone2) { create(:milestone, badge: badge, position: 2) }
  let(:milestone3) { create(:milestone, badge: badge, position: 3) }

  describe '#call' do
    context 'repositioning Launch within the same milestone' do
      let(:launch) { build(:launch, milestone: milestone1) }
      let(:launch_challenge) do
        build(:challenge, challengeable: launch, parent_type: 'Milestone', parent_id: milestone1.id).tap(&:save!)
      end

      it 'updates position successfully' do
        position_params = {
          'from_milestone_id' => milestone1.id,
          'milestone_id' => milestone1.id,
          'position' => 2
        }

        result = described_class.new(launch_challenge, position_params).call

        expect(result).to be_valid
        expect(result.data[:message]).to eq('Challenge position updated successfully')
      end
    end

    context 'moving BadgeTask to another milestone' do
      let(:badge_task) { build(:badge_task, milestone: milestone1) }
      let(:badge_task_challenge) do
        build(:challenge, parent_type: 'Milestone', parent_id: milestone1.id, challengeable: badge_task).tap(&:save!)
      end

      it 'moves BadgeTask to new milestone and sets correct position' do
        position_params = {
          'from_milestone_id' => milestone1.id,
          'milestone_id' => milestone2.id,
          'position' => 1
        }

        result = described_class.new(badge_task_challenge, position_params).call

        expect(result).to be_valid

        updated = MilestoneChallengePosition.find_by(challengeable: badge_task)
        expect(updated.milestone_id).to eq(milestone2.id)
        expect(updated.position).to eq(1)
      end
    end

    context 'moving Close to another milestone' do
      let(:close) { build(:close, milestone: milestone1) }
      let(:close_challenge) do
        build(:challenge, parent_type: 'Milestone', parent_id: milestone1.id, challengeable: close).tap(&:save!)
      end

      it 'moves Close to new milestone and sets position correctly' do
        position_params = {
          'from_milestone_id' => milestone1.id,
          'milestone_id' => milestone3.id,
          'position' => 3
        }

        result = described_class.new(close_challenge, position_params).call

        expect(result).to be_valid

        position_record = MilestoneChallengePosition.find_by(challengeable: close)
        expect(position_record.milestone_id).to eq(milestone3.id)
        # Due to normalization, single item in milestone gets position 1
        expect(position_record.position).to eq(1)
      end
    end

    context 'when from_milestone_id is invalid' do
      let(:badge_task) { build(:badge_task, milestone: milestone1) }
      let(:badge_task_challenge) do
        build(:challenge, parent_type: 'Milestone', parent_id: milestone1.id, challengeable: badge_task).tap(&:save!)
      end

      it 'returns error' do
        position_params = {
          'from_milestone_id' => 0,
          'milestone_id' => milestone1.id,
          'position' => 1
        }

        result = described_class.new(badge_task_challenge, position_params).call

        expect(result).not_to be_valid
        expect(result.data[:error]).to match(/Couldn't find Milestone/)
      end
    end
  end
end
