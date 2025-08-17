# frozen_string_literal: true

FactoryBot.define do
  factory :close do
    association :milestone
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Close #{n}" }
    sequence(:description) { FFaker::Lorem.sentence }
    sequence(:ref_id) { |n| n }
    sequence(:position) { |n| n }
    can_be_completed_by { 'student' }
    sequence(:points_target) { |n| n }
    sequence(:points_instructions) { FFaker::Lorem.sentence }

    trait :first do
      position { 1 }
      ref_id { 1 }
    end

    trait :second do
      position { 2 }
      ref_id { 2 }
    end

    trait :third do
      position { 3 }
      ref_id { 3 }
    end
  end
end
