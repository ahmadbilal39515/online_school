require 'rails_helper'

RSpec.describe Comment, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(Comment).to be < ApplicationRecord
    end
    
    # Add specific tests for Comment here
    pending 'Add meaningful tests for Comment'
  end
end
