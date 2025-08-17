require 'rails_helper'

RSpec.describe Category, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(Category).to be < ApplicationRecord
    end
    
    # Add specific tests for Category here
    pending 'Add meaningful tests for Category'
  end
end
