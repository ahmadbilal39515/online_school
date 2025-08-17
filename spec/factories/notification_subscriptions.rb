# frozen_string_literal: true

FactoryBot.define do
  factory :notification_subscription do
    association :user
    association :subscribable, factory: :badge
    is_subscribed { true }

    trait :subscribed do
      is_subscribed { true }
    end

    trait :unsubscribed do
      is_subscribed { false }
    end
  end
end
