# frozen_string_literal: true

FactoryBot.define do
  factory :survey_task do
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Survey Task #{n}" }
    sequence(:description) { FFaker::Lorem.sentence }
    has_quality_scoring { false }

    trait :with_quality_scoring do
      has_quality_scoring { true }
    end

    trait :without_quality_scoring do
      has_quality_scoring { false }
    end
  end
end
