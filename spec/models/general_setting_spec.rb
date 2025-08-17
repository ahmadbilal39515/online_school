require 'rails_helper'

RSpec.describe GeneralSetting, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(GeneralSetting).to be < ApplicationRecord
    end
    
    # Add specific tests for GeneralSetting here
    pending 'Add meaningful tests for GeneralSetting'
  end
end
