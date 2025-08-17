require 'rails_helper'

RSpec.describe BadgePlan, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(BadgePlan).to be < ApplicationRecord
    end
    
    # Add specific tests for BadgePlan here
    pending 'Add meaningful tests for BadgePlan'
  end
end
