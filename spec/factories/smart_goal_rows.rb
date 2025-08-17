# frozen_string_literal: true

FactoryBot.define do
  factory :smart_goal_row do
    association :smart_method
    association :user
    sequence(:date) { |n| Date.current + n.days }
  end
end
