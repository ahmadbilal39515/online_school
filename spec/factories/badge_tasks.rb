# frozen_string_literal: true

FactoryBot.define do
  factory :badge_task do
    association :milestone
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Task #{n}" }
    sequence(:position) { |n| n }

    trait :first do
      position { 1 }
    end

    trait :second do
      position { 2 }
    end

    trait :third do
      position { 3 }
    end
  end
end
