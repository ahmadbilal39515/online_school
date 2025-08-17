class BadgeSubmission < ApplicationRecord
  include Versionable, SubmissionForRateable

  belongs_to :badge_assignment

  has_one :badge, through: :badge_assignment
  has_one :user, through: :badge_assignment

  validates :badge_assignment_id, uniqueness: true

  delegate :first_name, to: :user, prefix: true
  delegate :number_of_peer_approvals_required, to: :badge

  alias :parent :badge
end
