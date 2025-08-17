class PlanTemplateRequirement < ApplicationRecord
  after_destroy :destroy_associated_assignments

  belongs_to :plan_template
  belongs_to :category, touch: true
  has_one :studio, through: :plan_template

  has_many :plan_template_categories, through: :plan_template, source: :category_requirements

  validate :category_in_studio?
  validates :category_id, uniqueness: { scope: :plan_template_id,
    message: "Each category can only be listed once" }

  scope :alphabetically, -> { joins(:category).order("categories.name asc") }

  delegate :name, to: :category, prefix: true
  delegate :subscribers, to: :plan_template

  def assignments
    plan_template.assignments.where(category: category)
  end

  private

    def destroy_associated_assignments
      assignments.destroy_all
    end

    def category_in_studio?
      unless category.in?(studio.categories)
        errors.add(:to, "This category cannot be added to this badge plan. Please try something different.")
      end
    end
end
