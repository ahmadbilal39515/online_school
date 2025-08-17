# frozen_string_literal: true

require 'rails_helper'

RSpec.describe BadgeTask, type: :model do
  let(:milestone) { create(:milestone) }

  describe 'validations' do
    it 'is valid with valid attributes' do
      badge_task = BadgeTask.new(milestone: milestone)
      expect(badge_task.valid?).to be_truthy
    end

    it 'is invalid without milestone' do
      badge_task = BadgeTask.new(milestone: nil)
      expect(badge_task.valid?).to be_falsy
      expect(badge_task.errors[:milestone]).to be_present
    end
  end

  describe 'associations' do
    it { should belong_to(:milestone) }
  end

  describe 'basic functionality' do
    it 'can be created with valid attributes' do
      badge_task = build_stubbed(:badge_task)
      expect(badge_task.milestone).to be_present
    end

    it 'belongs to a milestone' do
      badge_task = build_stubbed(:badge_task, milestone: milestone)
      expect(badge_task.milestone).to eq(milestone)
    end

    it 'has required fields' do
      badge_task = build_stubbed(:badge_task)
      expect(badge_task).to respond_to(:milestone)
      expect(badge_task).to respond_to(:name)
    end
  end
end
