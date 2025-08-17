class PeerReview < ApplicationRecord
  include Notifiable, Orderable

  PEER_REVIEWABLE_TYPES = ["BadgeAssignment", "Submission"]

  after_update :add_notifications

  belongs_to :peer_reviewable, polymorphic: true, touch: true
  belongs_to :reviewer, class_name: "User"

  validates :status, inclusion: { in: ["approved", "denied", "not_reviewed_yet"] }
  validates :peer_reviewable_type, inclusion: { in: PEER_REVIEWABLE_TYPES }

  delegate :reviewee, to: :peer_reviewable, allow_nil: true
  delegate :first_name, :name, to: :reviewer, prefix: true
  delegate :notifiable_path, :peer_reviewable_parent, to: :peer_reviewable

  scope :approved, -> { where(status: "approved") }
  scope :denied, -> { where(status: "denied") }

  def approved?
    status == "approved"
  end

  def denied?
    status == "denied"
  end

  def notification_triggerer
    reviewer
  end

  def local_notification_recipients
    [reviewee]
  end

  def local_notification_attributes
    { properties: { review_status: status, is_update: created_at != updated_at } }
  end

  alias_method :parent, :peer_reviewable
end
