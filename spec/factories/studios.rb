# frozen_string_literal: true

FactoryBot.define do
  factory :studio do
    association :school
    sequence(:random_id) { |n| "studio-#{n}-#{FFaker::Lorem.characters(8)}" }
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Studio #{n}" }
    sequence(:weekly_tracker) { FFaker::Lorem.word }
    uses_badges { true }
    uses_eagle_bucks { true }
    uses_post_board { true }
    uses_time_based_badge_plans { false }
    uses_mentors_module { false }
    weekly_tracker_days_of_the_week { ['', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'] }

    trait :with_badges do
      uses_badges { true }
    end

    trait :with_eagle_bucks do
      uses_eagle_bucks { true }
    end

    trait :with_post_board do
      uses_post_board { true }
    end

    trait :with_time_based_plans do
      uses_time_based_badge_plans { true }
    end

    trait :with_mentors do
      uses_mentors_module { true }
    end
  end
end
