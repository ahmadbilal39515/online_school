class CustomDueDate < ApplicationRecord
  include DueDateable

  belongs_to :user
  belongs_to :challenge

  has_one :studio, through: :challenge

  after_save :appropriate_touch
  after_destroy :appropriate_touch

  delegate :challengeable, to: :challenge
  delegate :category, to: :challengeable
  delegate :badge, to: :challenge, allow_nil: true

  validates :due_date, presence: true
  validates :user_id, uniqueness: { scope: :challenge_id,
    message: "User already has custom due date for this challenge" }
  validate :challenge_can_have_custom_due_dates

  private

    def challenge_can_have_custom_due_dates
      unless challenge.can_have_custom_due_dates
        errors.add(:challenge, "This challenge cannot have custom due dates.")
      end
    end

    def appropriate_touch
      studio.badge_assignments.find_by(badge_plan: user.badge_plans, badge: badge).try(:touch) if challenge.type == "BadgeTask"
    end
end
