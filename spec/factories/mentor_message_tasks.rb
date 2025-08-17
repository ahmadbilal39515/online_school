# frozen_string_literal: true

FactoryBot.define do
  factory :mentor_message_task do
    sequence(:name) { |n| "#{FFaker::Lorem.word.capitalize} Mentor Message #{n}" }
    sequence(:mentor_notes) { FFaker::Lorem.sentence }
  end
end
