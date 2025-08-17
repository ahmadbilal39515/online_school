class PlanTemplateLevel < ApplicationRecord
  belongs_to :plan_template
  has_many :assignments, -> { oldest }, class_name: "PlanTemplateBadgeAssignment", dependent: :destroy

  before_destroy :remove_association_with_badge_plan_assignments
  before_validation :set_position, on: :create

  validates :name, :position, presence: true

  scope :oldest, -> { order created_at: :asc }
  scope :by_position, -> { order position: :asc }

  delegate :subscribers, to: :plan_template

  private

    def remove_association_with_badge_plan_assignments
      BadgeAssignment.where(plan_template_level_id: self.id).placeholders.destroy_all
      BadgeAssignment.where(plan_template_level_id: self.id).update_all(plan_template_level_id: nil)
    end

    def set_position
      self.position = ( plan_template.levels.pluck(:position).max.presence || 0 ) + 1
    end
end
