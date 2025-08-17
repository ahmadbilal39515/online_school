require 'rails_helper'

RSpec.describe SchoolEnrollment, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(SchoolEnrollment).to be < ApplicationRecord
    end
    
    # Add specific tests for SchoolEnrollment here
    pending 'Add meaningful tests for SchoolEnrollment'
  end
end
