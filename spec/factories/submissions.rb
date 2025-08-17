# frozen_string_literal: true

FactoryBot.define do
  factory :submission do
    association :user
    association :challenge
  end
end
