# frozen_string_literal: true

require 'rails_helper'

RSpec.describe AccessAndUseAgreement, type: :model do
  let(:user) { create(:user, :student) }
  let(:school) { create(:school) }
  let(:agreement) { AccessAndUseAgreement.new(user: user) }

  describe 'validations' do
    it 'should be valid with valid attributes' do
      expect(agreement.valid?).to be_truthy
    end

    it 'should require a user' do
      agreement.user = nil
      expect(agreement.valid?).to be_falsy
      expect(agreement.errors[:user]).to be_present
    end
  end

  describe 'associations' do
    it { should belong_to(:user) }
  end

  describe 'basic functionality' do
    it 'can be created with valid attributes' do
      agreement = build_stubbed(:access_and_use_agreement)
      expect(agreement.user).to be_present
    end
  end
end
