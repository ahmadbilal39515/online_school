require 'rails_helper'

RSpec.describe MentorInvite, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(MentorInvite).to be < ApplicationRecord
    end
    
    # Add specific tests for MentorInvite here
    pending 'Add meaningful tests for MentorInvite'
  end
end
