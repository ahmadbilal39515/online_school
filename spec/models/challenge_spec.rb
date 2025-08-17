require 'rails_helper'

RSpec.describe Challenge, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(Challenge).to be < ApplicationRecord
    end
    
    # Add specific tests for Challenge here
    pending 'Add meaningful tests for Challenge'
  end
end
