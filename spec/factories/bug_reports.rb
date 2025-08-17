# frozen_string_literal: true

FactoryBot.define do
  factory :bug_report do
    sequence(:description) { FFaker::Lorem.paragraph }
    sequence(:url) { |n| "#{FFaker::Internet.http_url}#{n}" }
    bug_type { 'bug' }
    association :user

    trait :bug do
      bug_type { 'bug' }
    end

    trait :feature do
      bug_type { 'feature' }
    end

    trait :other do
      bug_type { 'other' }
    end

    trait :with_reporter do
      user { nil }
      sequence(:reporter_name) { FFaker::Name.name }
      sequence(:reporter_email) { |n| "#{FFaker::Internet.user_name}#{n}@#{FFaker::Internet.domain_name}" }
    end

    trait :anonymous do
      user { nil }
      sequence(:reporter_email) { |n| "#{FFaker::Internet.user_name}#{n}@#{FFaker::Internet.domain_name}" }
    end
  end
end
