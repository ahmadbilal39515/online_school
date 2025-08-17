# frozen_string_literal: true

FactoryBot.define do
  factory :badge do
    association :category
    association :creator, factory: %i[user guide]
    association :studio
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Badge #{n}" }
    sequence(:random_id) { |n| "badge-#{n}-#{FFaker::Lorem.characters(8)}" }
    status { 'published' }

    trait :draft do
      status { 'draft' }
    end

    trait :published do
      status { 'published' }
    end

    trait :archived do
      status { 'archived' }
    end
  end
end
