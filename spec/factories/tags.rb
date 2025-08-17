# frozen_string_literal: true

FactoryBot.define do
  factory :tag do
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Tag #{n}" }
  end
end
