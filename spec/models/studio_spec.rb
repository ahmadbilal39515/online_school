require 'rails_helper'

RSpec.describe Studio, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(Studio).to be < ApplicationRecord
    end
    
    # Add specific tests for Studio here
    pending 'Add meaningful tests for Studio'
  end
end
