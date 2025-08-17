# frozen_string_literal: true

FactoryBot.define do
  factory :survey_question do
    association :survey_task
    sequence(:content) { FFaker::Lorem.sentence }
    rating { 'required' }
    comment { 'required' }

    trait :rating_required do
      rating { 'required' }
    end

    trait :rating_optional do
      rating { 'optional' }
    end

    trait :comment_required do
      comment { 'required' }
    end

    trait :comment_optional do
      comment { 'optional' }
    end
  end
end
