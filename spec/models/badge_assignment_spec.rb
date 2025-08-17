require 'rails_helper'

RSpec.describe BadgeAssignment, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(BadgeAssignment).to be < ApplicationRecord
    end
    
    # Add specific tests for BadgeAssignment here
    pending 'Add meaningful tests for BadgeAssignment'
  end
end
