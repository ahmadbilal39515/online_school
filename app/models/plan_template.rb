class PlanTemplate < ApplicationRecord
  include RandomId, Statusable, Orderable

  belongs_to :studio
  belongs_to :creator, class_name: "User", optional: true
  has_many :requirements, -> { includes(:category) }, class_name: "PlanTemplateRequirement", inverse_of: :plan_template
  has_many :category_requirements, through: :requirements, source: :category
  has_many :levels, class_name: "PlanTemplateLevel", inverse_of: :plan_template, dependent: :destroy
  has_many :assignments, through: :levels, class_name: "PlanTemplateBadgeAssignment", inverse_of: :plan_template
  has_many :assigned_badges, through: :assignments, class_name: "Badge", source: :badge
  has_many :badge_plans
  has_many :subscribers, -> { active.alphabetically }, through: :badge_plans, source: :user

  before_save :remove_default_plan_template, if: :will_save_change_to_is_default?

  validates :name, presence: true
  validates :badge_size, inclusion: { in: ["sm", "lg"] }
  validate :only_one_default_per_studio

  accepts_nested_attributes_for :requirements, reject_if: :all_blank, allow_destroy: true

  scope :default, -> { where is_default: true }

  def assignments_for category, level
    assignments.where(plan_template_level_id: level, category: category).includes(:plan_template)
  end

  def assignments_for_category category
    assignments.where(category: category)
  end

  def assignments_for_level level
    assignments.where(plan_template_level_id: level)
  end

  private
    def only_one_default_per_studio
      if studio.plan_templates.default.size > 1
        errors.add(:to, "There can only be one default per Studio.")
      end
    end

    def remove_default_plan_template
      studio.plan_templates.default.update_all(is_default: false)
    end
end
