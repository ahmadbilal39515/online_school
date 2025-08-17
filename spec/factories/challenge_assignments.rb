# frozen_string_literal: true

FactoryBot.define do
  factory :challenge_assignment do
    association :user
    association :challenge
  end
end
