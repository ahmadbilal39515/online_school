require 'rails_helper'

RSpec.describe QualityScoringTask, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(QualityScoringTask).to be < ApplicationRecord
    end
    
    # Add specific tests for QualityScoringTask here
    pending 'Add meaningful tests for QualityScoringTask'
  end
end
