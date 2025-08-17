# frozen_string_literal: true

FactoryBot.define do
  factory :challenge do
    association :creator, factory: %i[user guide]
    association :studio
    association :school
    association :challengeable, factory: :one_off_task
    sequence(:random_id) { |n| "challenge-#{n}-#{FFaker::Lorem.characters(8)}" }
    sequence(:due_date) { |n| Time.current.beginning_of_week + n.hours }
    status { 'published' }

    trait :draft do
      status { 'draft' }
    end

    trait :published do
      status { 'published' }
    end

    trait :archived do
      status { 'archived' }
    end

    trait :with_badge_task do
      association :challengeable, factory: :badge_task
      association :parent, factory: :milestone
    end

    trait :with_one_off_task do
      association :challengeable, factory: :one_off_task
    end

    trait :with_mentor_message do
      association :challengeable, factory: :mentor_message_task
      sequence(:mentor_notes) { FFaker::Lorem.sentence }
    end
  end
end
