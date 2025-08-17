class MilestoneChallengePosition < ApplicationRecord
  belongs_to :milestone
  belongs_to :challengeable, polymorphic: true

  acts_as_list scope: :milestone

  validates :position, presence: true, numericality: { greater_than: 0 }

  scope :ordered, -> { order(position: :asc) }
  scope :for_milestone, ->(milestone) { where(milestone: milestone) }
end
