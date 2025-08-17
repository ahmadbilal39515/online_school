# frozen_string_literal: true

require 'rails_helper'

RSpec.describe NormalizePositionService, type: :service do
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:badge) { create(:badge, studio: studio) }
  let(:milestone) { create(:milestone, badge: badge) }

  describe '#call' do
    context 'when positions have gaps' do
      let!(:badge_task1) { create(:badge_task, milestone: milestone) }
      let!(:badge_task2) { create(:badge_task, milestone: milestone) }
      let!(:badge_task3) { create(:badge_task, milestone: milestone) }

      before do
        # Clear auto-created positions
        MilestoneChallengePosition.where(milestone: milestone).destroy_all

        # Create positions with gaps (2, 5, 7)
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: badge_task1,
          position: 2
        )
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: badge_task2,
          position: 5
        )
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: badge_task3,
          position: 7
        )
      end

      it 'normalizes positions to start from 1 with no gaps' do
        result = described_class.new(milestone).call

        expect(result).to be_valid
        expect(result.success?).to be true
        expect(result.data[:message]).to eq('Positions normalized successfully')
        expect(result.data[:positions]).to eq([1, 2, 3])

        # Verify database was updated
        positions = milestone.milestone_challenge_positions.ordered.pluck(:position)
        expect(positions).to eq([1, 2, 3])
      end
    end

    context 'when positions are already normalized' do
      let!(:badge_task1) { create(:badge_task, milestone: milestone) }
      let!(:badge_task2) { create(:badge_task, milestone: milestone) }

      before do
        # Clear auto-created positions
        MilestoneChallengePosition.where(milestone: milestone).destroy_all

        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: badge_task1,
          position: 1
        )
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: badge_task2,
          position: 2
        )
      end

      it 'does not change already normalized positions' do
        result = described_class.new(milestone).call

        expect(result).to be_valid
        expect(result.data[:positions]).to eq([1, 2])
      end
    end

    context 'when milestone has no positions' do
      it 'returns success with empty positions' do
        result = described_class.new(milestone).call

        expect(result).to be_valid
        expect(result.data[:positions]).to eq([])
      end
    end

    context 'when an error occurs' do
      before do
        allow_any_instance_of(MilestoneChallengePosition).to receive(:update_column).and_raise(StandardError,
                                                                                               'Database error')
      end

      it 'returns error result' do
        # Create a position that will trigger the error
        badge_task = create(:badge_task, milestone: milestone)
        # Clear auto-created position
        MilestoneChallengePosition.where(milestone: milestone).destroy_all
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: badge_task,
          position: 2
        )

        result = described_class.new(milestone).call

        expect(result).not_to be_valid
        expect(result.data[:error]).to eq('Database error')
        expect(result.status).to eq(:unprocessable_entity)
      end
    end

    context 'with mixed challengeable types' do
      let!(:badge_task) { create(:badge_task, milestone: milestone) }
      let!(:launch) { create(:launch, milestone: milestone) }
      let!(:close) { create(:close, milestone: milestone) }

      before do
        # Clear auto-created positions
        MilestoneChallengePosition.where(milestone: milestone).destroy_all

        # Create positions with gaps for different types
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: badge_task,
          position: 3
        )
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: launch,
          position: 5
        )
        MilestoneChallengePosition.create!(
          milestone: milestone,
          challengeable: close,
          position: 8
        )
      end

      it 'normalizes positions maintaining order across types' do
        result = described_class.new(milestone).call

        expect(result.data[:positions]).to eq([1, 2, 3])

        # Verify each item maintained its relative order
        badge_task_pos = MilestoneChallengePosition.find_by(challengeable: badge_task).position
        launch_pos = MilestoneChallengePosition.find_by(challengeable: launch).position
        close_pos = MilestoneChallengePosition.find_by(challengeable: close).position

        expect(badge_task_pos).to be < launch_pos
        expect(launch_pos).to be < close_pos
        expect([badge_task_pos, launch_pos, close_pos]).to eq([1, 2, 3])
      end
    end
  end
end
