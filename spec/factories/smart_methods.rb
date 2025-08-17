# frozen_string_literal: true

FactoryBot.define do
  factory :smart_method do
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Method #{n}" }
    sequence(:description) { FFaker::Lorem.sentence }
    sequence(:random_id) { |n| "smart-method-#{n}-#{FFaker::Lorem.characters(8)}" }
  end
end
