# frozen_string_literal: true

FactoryBot.define do
  factory :one_off_task do
    association :category
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} One-Off Task #{n}" }
    can_be_completed_by { 'studio' }

    trait :creator_completable do
      can_be_completed_by { 'creator' }
    end

    trait :studio_completable do
      can_be_completed_by { 'studio' }
    end
  end
end
