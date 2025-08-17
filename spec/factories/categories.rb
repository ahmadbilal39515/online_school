# frozen_string_literal: true

FactoryBot.define do
  factory :category do
    association :studio
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} #{n}" }
    sequence(:random_id) { |n| "category-#{n}-#{FFaker::Lorem.characters(8)}" }
  end
end
