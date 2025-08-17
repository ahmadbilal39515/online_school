# frozen_string_literal: true

FactoryBot.define do
  factory :milestone do
    association :badge
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Milestone #{n}" }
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
