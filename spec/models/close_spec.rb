# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Close, type: :model do
  let(:milestone) { create(:milestone) }

  describe 'validations' do
    it 'is valid with valid attributes' do
      close = Close.new(milestone: milestone)
      expect(close.valid?).to be_truthy
    end

    it 'is invalid without milestone' do
      close = Close.new(milestone: nil)
      expect(close.valid?).to be_falsy
      expect(close.errors[:milestone]).to be_present
    end
  end

  describe 'associations' do
    it { should belong_to(:milestone) }
  end

  describe 'basic functionality' do
    it 'can be created with valid attributes' do
      close = build_stubbed(:close)
      expect(close.milestone).to be_present
    end

    it 'belongs to a milestone' do
      close = build_stubbed(:close, milestone: milestone)
      expect(close.milestone).to eq(milestone)
    end
  end
end
