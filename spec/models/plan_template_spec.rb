require 'rails_helper'

RSpec.describe PlanTemplate, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(PlanTemplate).to be < ApplicationRecord
    end
    
    # Add specific tests for PlanTemplate here
    pending 'Add meaningful tests for PlanTemplate'
  end
end
