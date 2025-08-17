# frozen_string_literal: true

FactoryBot.define do
  factory :studio_enrollment do
    association :studio
    association :school_enrollment
  end
end
