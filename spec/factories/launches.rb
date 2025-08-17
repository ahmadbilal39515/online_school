# frozen_string_literal: true

FactoryBot.define do
  factory :launch do
    association :milestone
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Launch #{n}" }
    sequence(:description) { FFaker::Lorem.sentence }
    sequence(:position) { |n| n }
    can_be_completed_by { 'student' }
    sequence(:points_target) { |n| n * 5 }
    sequence(:points_instructions) { FFaker::Lorem.sentence }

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
