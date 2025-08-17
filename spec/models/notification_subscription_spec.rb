require 'rails_helper'

RSpec.describe NotificationSubscription, type: :model do
  describe 'basic functionality' do
    it 'exists as a model' do
      expect(NotificationSubscription).to be < ApplicationRecord
    end
    
    # Add specific tests for NotificationSubscription here
    pending 'Add meaningful tests for NotificationSubscription'
  end
end
