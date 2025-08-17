require 'rails_helper'

RSpec.describe StudioEnrollment, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(StudioEnrollment).to be < ApplicationRecord
    end
    
    # Add specific tests for StudioEnrollment here
    pending 'Add meaningful tests for StudioEnrollment'
  end
end
