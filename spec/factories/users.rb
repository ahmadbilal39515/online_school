# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:first_name) { FFaker::Name.first_name }
    sequence(:last_name) { FFaker::Name.last_name }
    sequence(:email) { |n| "#{FFaker::Internet.user_name}#{n}@#{FFaker::Internet.domain_name}" }
    sequence(:auth0_uid) { |n| "auth0-uid-#{n}-#{FFaker::Lorem.characters(8)}" }
    sequence(:random_id) { |n| "user-#{n}-#{FFaker::Lorem.characters(8)}" }
    sequence(:notes) { FFaker::Lorem.sentence }
    sequence(:birth_date) { FFaker::Date.birthday(min_age: 18, max_age: 65) }
    role { 'student' }

    trait :student do
      role { 'student' }
    end

    trait :guide do
      role { 'guide' }
    end

    trait :school_admin do
      role { 'school_admin' }
    end

    trait :super_admin do
      role { 'super_admin' }
    end

    trait :mentor do
      role { 'mentor' }
    end
  end
end
