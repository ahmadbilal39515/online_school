class PlanTemplateBadgeAssignment < ApplicationRecord
  include Orderable

  after_create :update_badge_plans_with_addition
  after_destroy :update_badge_plans_with_deletion

  belongs_to :badge, optional: true
  belongs_to :plan_template_level
  belongs_to :category, touch: true

  has_one :plan_template, through: :plan_template_level
  has_many :category_badges, -> { active }, through: :category, source: :badges

  validate :not_already_in_plan_template, if: -> { badge_id.present? }

  delegate :name, to: :badge, prefix: true, allow_nil: true

  scope :placeholders, -> { where(badge_id: nil) }

  def is_placeholder?
    badge_id.nil?
  end

  def badges_available
    category_badges - plan_template.assigned_badges
  end

  private

    def not_already_in_plan_template
      if plan_template.assignments.find_by(badge_id: badge_id)
        errors.add(:to, "Badge already added to Plan Template")
      end
    end

    def update_badge_plans_with_addition
      BadgePlan.transaction do
        plan_template.touch
        plan_template.badge_plans.includes(:assignments).map { |badge_plan| BadgePlanSetup.new(badge_plan).addition_of_badge_to_plan_template(badge, category, plan_template_level) }
      end
    end

    def update_badge_plans_with_deletion
      BadgePlan.transaction do
        plan_template.touch
        plan_template.badge_plans.includes(:assignments).map { |badge_plan| BadgePlanSetup.new(badge_plan).deletion_of_badge_from_plan_template(badge, category, plan_template_level) }
      end
    end
end
