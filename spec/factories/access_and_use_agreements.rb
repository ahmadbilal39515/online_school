# frozen_string_literal: true

FactoryBot.define do
  factory :access_and_use_agreement do
    association :user
    sequence(:signature) { |n| "#{FFaker::Name.name} #{n}" }
    signed { true }

    trait :signed do
      signed { true }
    end

    trait :unsigned do
      signed { false }
    end
  end
end
