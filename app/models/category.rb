class Category < ApplicationRecord
  include RandomId, Archivable, Orderable

  belongs_to :studio, touch: true
  has_many :smart_methods, dependent: :destroy
  has_many :active_smart_methods, -> { active }, class_name: "SmartMethod"
  has_many :badges, dependent: :destroy
  has_many :active_badges, -> { active }, class_name: "Badge"
  has_many :active_and_draft_badges_alphabetically, -> { active_and_draft.alphabetically }, class_name: "Badge"
  has_many :plan_template_requirements, dependent: :destroy

  delegate :name, to: :studio, prefix: true

  scope :by_studio, -> { includes(:studio).order("studios.name ASC") }
  scope :hidden_from_mentors, -> { where hidden_from_mentors: true }
end
