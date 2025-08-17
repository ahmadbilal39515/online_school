# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Versioning', type: :request do
  let(:user) { create(:user, :student) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:challenge) { create(:challenge, studio: studio, school: school) }

  before do
    log_in_as(user)
  end

  describe 'Submission versioning' do
    it 'creates a version when submission is updated' do
      submission = Submission.new challenge: challenge, user: user, content: 'Helo'

      expect {
        submission.save!
      }.not_to change(Version, :count)

      expect {
        submission.update content: 'Hello', updated_at: Time.now + 1.second
      }.to change(Version, :count).by(1)
      
      expect(Version.last.event).to eq('create')
      expect(Version.last.object_attributes['content']).to eq('Helo')

      expect {
        submission.update content: 'Hello there!', updated_at: Time.now + 2.second
      }.to change(Version, :count).by(1)
      
      expect(Version.last.event).to eq('update')
      expect(Version.last.object_attributes['content']).to eq('Hello')
    end
  end
end
