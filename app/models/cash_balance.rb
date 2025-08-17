class CashBalance < ApplicationRecord
  belongs_to :user
  belongs_to :studio

  validates :studio_id, uniqueness: { scope: :user_id,
    message: "This user already has a cash balance" }

  scope :active_students_only, -> (studio) { includes(:user).where(studio: studio, user: studio.students) }
end
