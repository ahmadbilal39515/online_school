require 'rails_helper'

RSpec.describe CloneStudioJob, type: :job do
  describe 'basic functionality' do
    it 'exists as a job' do
      expect(CloneStudioJob).to be < ApplicationJob
    end
    
    # Add specific tests for CloneStudioJob here
    pending 'Add meaningful tests for CloneStudioJob'
  end
end
