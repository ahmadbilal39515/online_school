# frozen_string_literal: true

FactoryBot.define do
  factory :school do
    sequence(:random_id) { |n| "school-#{n}-#{FFaker::Lorem.characters(8)}" }
    sequence(:name) { |n| "#{FFaker::Company.name} School #{n}" }
    sequence(:city) { FFaker::Address.city }
    sequence(:region) { FFaker::AddressUS.state }
    sequence(:zip) { FFaker::AddressUS.zip_code }
    sequence(:country) { FFaker::AddressUS.country_code }
    sequence(:attendee_singular) { FFaker::Lorem.word.capitalize }
    sequence(:attendee_plural) { |_n| "#{FFaker::Lorem.word.capitalize}s" }
    time_zone { 'America/Chicago' }
  end
end
