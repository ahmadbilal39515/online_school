class BugReport < ApplicationRecord
  belongs_to :user, optional: true
  has_one_attached :screenshot

  validates :reporter_email, presence: true, format: { with: /\A[^@\s]+@[^@\s]+\.[^@\s]+\z/, message: "must be a valid email address" }, if: -> { user.blank? }
end
