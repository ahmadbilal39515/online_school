# frozen_string_literal: true

FactoryBot.define do
  factory :survey_reviewee_assignment do
    association :user
    association :survey_task
  end
end
