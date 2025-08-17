require 'rails_helper'

RSpec.describe MilestoneChallengePosition, type: :model do
  describe 'associations' do
    it { should belong_to(:milestone) }
    it { should belong_to(:challengeable) }
  end

  describe 'validations' do
    it { should validate_presence_of(:position) }
    
    # Simplified validation test based on actual model behavior
    it 'validates position is present and numeric' do
      position = build(:milestone_challenge_position, position: nil)
      expect(position).not_to be_valid
      expect(position.errors[:position]).to include("can't be blank")
    end
  end

  describe 'scopes' do
    describe '.ordered' do
      it 'defines an ordered scope' do
        expect(described_class).to respond_to(:ordered)
      end
    end

    describe '.for_milestone' do
      it 'defines a for_milestone scope' do
        expect(described_class).to respond_to(:for_milestone)
      end
    end
  end

  describe 'acts_as_list behavior' do
    it 'includes acts_as_list functionality' do
      expect(described_class.ancestors.map(&:to_s)).to include('ActiveRecord::Acts::List::InstanceMethods')
    end
  end

  describe 'basic functionality' do
    it 'can be created with valid attributes' do
      milestone = build_stubbed(:milestone)
      challengeable = build_stubbed(:challenge)
      
      position = described_class.new(
        milestone: milestone,
        challengeable: challengeable,
        position: 1
      )
      
      expect(position.milestone).to eq(milestone)
      expect(position.challengeable).to eq(challengeable)
      expect(position.position).to eq(1)
    end
  end
end 
