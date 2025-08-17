# frozen_string_literal: true

FactoryBot.define do
  factory :mentorship do
    association :mentee, factory: %i[user student]
    association :mentor, factory: %i[user mentor]
    association :studio
  end
end
