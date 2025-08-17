# frozen_string_literal: true

FactoryBot.define do
  factory :survey_quality_score do
    association :survey_question_submission
    association :reviewer, factory: :user
    sequence(:score) { |n| (n % 5) + 1 }

    trait :high_score do
      score { 5 }
    end

    trait :low_score do
      score { 1 }
    end

    trait :medium_score do
      score { 3 }
    end
  end
end
