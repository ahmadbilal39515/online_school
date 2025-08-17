# frozen_string_literal: true

FactoryBot.define do
  factory :milestone_challenge_position do
    association :milestone
    association :challengeable, factory: :badge_task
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

    trait :with_launch do
      association :challengeable, factory: :launch
    end

    trait :with_badge_task do
      association :challengeable, factory: :badge_task
    end

    trait :with_close do
      association :challengeable, factory: :close
    end
  end
end
