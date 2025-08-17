require 'rails_helper'

RSpec.describe ReflectionQuestion, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(ReflectionQuestion).to be < ApplicationRecord
    end
    
    # Add specific tests for ReflectionQuestion here
    pending 'Add meaningful tests for ReflectionQuestion'
  end
end
