require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  describe '#milestone_challenge_position' do
    context 'when milestone_challenge_position exists' do
      it 'returns the position' do
        school = create(:school)
        studio = create(:studio, school: school)
        badge = create(:badge, studio: studio)
        milestone = create(:milestone, badge: badge)

        badge_task = build(:badge_task, milestone: milestone)
        challenge = build(:challenge, challengeable: badge_task, parent: milestone, school: school, studio: studio)
        challenge.save!

        create(:milestone_challenge_position, milestone: milestone, challengeable: badge_task, position: 1)

        position = badge_task.milestone_challenge_position.position

        expect(helper.milestone_challenge_position(badge_task.reload)).to eq(position)
      end
    end

    context 'when milestone_challenge_position is nil' do
      it 'returns nil' do
        school = create(:school)
        studio = create(:studio, school: school)
        badge = create(:badge, studio: studio)
        milestone = create(:milestone, badge: badge)

        badge_task = build(:badge_task, milestone: milestone)
        challenge = build(:challenge, challengeable: badge_task, parent: milestone, school: school, studio: studio)
        challenge.save!

        milestone.milestone_challenge_positions.destroy_all

        expect(helper.milestone_challenge_position(badge_task)).to be_nil
      end
    end
  end
end 
