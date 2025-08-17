# frozen_string_literal: true

FactoryBot.define do
  factory :survey_reviewee_submission do
    association :reviewer, factory: :user
    association :reviewee, factory: :user
    association :survey_task
  end
end
