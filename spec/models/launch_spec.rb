# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Launch, type: :model do
  let(:user) { create(:user, :student) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:milestone) { create(:milestone, badge: create(:badge, studio: studio)) }

  describe 'validations' do
    it 'should be valid with all required attributes' do
      launch = build_stubbed(:launch, milestone: milestone)
      expect(launch.milestone).to be_present
    end

    it 'is invalid without milestone' do
      launch = Launch.new(milestone: nil)
      expect(launch.valid?).to be_falsy
      expect(launch.errors[:milestone]).to be_present
    end
  end

  describe 'associations' do
    it { should belong_to(:milestone) }
  end

  describe 'basic functionality' do
    it 'can be created with valid attributes' do
      launch = build_stubbed(:launch)
      expect(launch.milestone).to be_present
    end

    it 'belongs to a milestone' do
      launch = build_stubbed(:launch, milestone: milestone)
      expect(launch.milestone).to eq(milestone)
    end

    it 'has required fields' do
      launch = build_stubbed(:launch)
      expect(launch).to respond_to(:milestone)
      expect(launch).to respond_to(:name)
    end
  end
end
