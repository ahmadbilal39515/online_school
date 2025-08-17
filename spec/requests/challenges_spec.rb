# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Challenges', type: :request do
  let(:user) { create(:user, :super_admin) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }
  let(:category) { create(:category, studio: studio) }
  let(:datetime) { Time.current.beginning_of_week + 10.hours }

  before do
    create(:school_enrollment, user: user, school: school)
    log_in_as(user)
  end

  describe 'POST /one_off_tasks' do
    it 'can create a one off challenge' do
      expect {
        post school_studio_tracking_one_off_tasks_path(school, studio),
             params: { one_off_task: { name: 'One Off', due_date: datetime,
                                       status: 'published', category_id: category.id } }
      }.to change(Challenge, :count).by(1)

      get school_studio_tracking_tracker_weekly_path(school, studio, date: datetime.to_date)
      expect(response.body).to include('One Off')
    end
  end
end
