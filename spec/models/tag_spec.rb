require 'rails_helper'

RSpec.describe Tag, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(Tag).to be < ApplicationRecord
    end
    
    # Add specific tests for Tag here
    pending 'Add meaningful tests for Tag'
  end
end
