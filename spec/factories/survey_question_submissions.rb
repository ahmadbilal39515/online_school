# frozen_string_literal: true

FactoryBot.define do
  factory :survey_question_submission do
    association :survey_reviewee_submission
    association :survey_question
    sequence(:rating) { |n| (n % 5) + 1 }
    sequence(:comment) { FFaker::Lorem.sentence }

    trait :high_rating do
      rating { 5 }
    end

    trait :low_rating do
      rating { 1 }
    end

    trait :medium_rating do
      rating { 3 }
    end
  end
end
