class Tag < ApplicationRecord
    has_many :taggings
    has_many :taggables, through: :taggings
    has_and_belongs_to_many :launches
  end
