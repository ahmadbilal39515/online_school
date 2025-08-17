require 'rails_helper'

RSpec.describe ChallengeAssignment, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(ChallengeAssignment).to be < ApplicationRecord
    end
    
    # Add specific tests for ChallengeAssignment here
    pending 'Add meaningful tests for ChallengeAssignment'
  end
end
