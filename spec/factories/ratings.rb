# frozen_string_literal: true

FactoryBot.define do
  factory :rating do
    association :rateable, factory: :badge
    rateable_type { 'Badge' }
    sequence(:fun) { |n| (n % 5) + 1 }
    sequence(:importance) { |n| (n % 5) + 1 }
    sequence(:learning) { |n| (n % 5) + 1 }

    trait :high_rating do
      fun { 5 }
      importance { 5 }
      learning { 5 }
    end

    trait :low_rating do
      fun { 1 }
      importance { 1 }
      learning { 1 }
    end

    trait :medium_rating do
      fun { 3 }
      importance { 3 }
      learning { 3 }
    end
  end
end
