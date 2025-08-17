class SmartMethod < ApplicationRecord
  include RandomId, Archivable, Orderable

  belongs_to :category, touch: true
  has_one :studio, through: :category

  delegate :name, to: :category, prefix: true
  delegate :elementary?, :mslp?, to: :studio, prefix: true

  validates :name,  presence: true
  validates :structure, inclusion: ["points", "cumulative", "total"]
  validates :additional_question_requirement, inclusion: ["required", "optional", "none"]

  scope :by_category, -> { includes(:category).order("categories.name ASC") }

  def has_additional_question?
    additional_question_requirement != "none" && additional_question.present?
  end

  def is_additional_question_required?
    additional_question_requirement == "required"
  end
end
