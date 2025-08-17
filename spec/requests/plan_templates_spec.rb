# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Plan Templates', type: :request do
  let(:user) { create(:user, :super_admin) }
  let(:school) { create(:school) }
  let(:studio) { create(:studio, school: school) }

  before do
    create(:school_enrollment, user: user, school: school)
    log_in_as(user)
  end

  describe 'POST /plan_templates' do
    it 'can create a plan template' do
      expect {
        post school_studio_badge_mgmt_plan_templates_path(school, studio),
             params: { plan_template: { name: 'Advanced Magic', badge_size: 'sm' } }
      }.to change(PlanTemplate, :count).by(1)

      get school_studio_badge_mgmt_plan_templates_path(school, studio)
      expect(response.body).to include('Advanced Magic')
    end
  end
end
