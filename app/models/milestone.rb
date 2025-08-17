class Milestone < ApplicationRecord
  include Archivable, Cloneable, ChallengesDateshiftable
  attr_accessor :purge_image

  has_one_attached :image, dependent: false

  belongs_to :badge, touch: true
  belongs_to :clone_source, class_name: "Milestone", optional: true

  has_one :studio, through: :badge

  has_many :challenges, as: :parent
  has_many :badge_tasks, through: :challenges, source: :challengeable, source_type: "BadgeTask", dependent: :destroy
  has_many :active_badge_tasks, -> { active.includes(:challenge) }, through: :challenges, source: :challengeable, source_type: "BadgeTask"
  has_many :active_and_draft_badge_tasks, -> { active_and_draft.includes([challenge: [:ratings, :custom_due_dates, challengeable: :badge]], [milestone: :badge]) }, through: :challenges, source: :challengeable, source_type: "BadgeTask"

  has_many :launches, through: :challenges, source: :challengeable, source_type: "Launch", dependent: :destroy
  has_many :active_launches, -> { active.includes(:challenge) }, through: :challenges, source: :challengeable, source_type: "Launch"
  has_many :active_and_draft_launches, -> { active_and_draft.distinct.includes([challenge: [:ratings, :custom_due_dates, challengeable: :badge]], [milestone: :badge]) }, through: :challenges, source: :challengeable, source_type: "Launch"

  has_many :closes, through: :challenges, source: :challengeable, source_type: "Close", dependent: :destroy
  has_many :active_closes, -> { active.includes(:challenge) }, through: :challenges, source: :challengeable, source_type: "Close"
  has_many :active_and_draft_closes, -> { active_and_draft.distinct.includes([challenge: [:ratings, :custom_due_dates, challengeable: :badge]], [milestone: :badge]) }, through: :challenges, source: :challengeable, source_type: "Close"
  has_many :milestone_challenge_positions, dependent: :destroy

  after_save :purge_image_now, if: :purge_image

  acts_as_list scope: :badge, top_of_list: 1

  validates :name, presence: true

  delegate :id, to: :studio, prefix: true

  scope :by_position, -> { order(position: :asc) }

  def parent
    badge
  end

  def status
    archived_at ? "archived" : "published"
  end

  def visible_challenges_for(school)
    filter_challenges_by_types_and_status(school, include_drafts: true)
  end

  def visible_learner_challenges_for(school)
    filter_challenges_by_types_and_status(school, include_drafts: false)
  end

  def filter_challenges_by_types_and_status(school, include_drafts: false)
    types_to_include = types_to_include(school)

    ordered_challengeable.select do |challengeable|
      challengeable_type = challengeable.milestone_challenge_position.challengeable_type
      challenge = challengeable.challenge

      status_condition = challenge.active? || (include_drafts && challenge.draft?)
      types_to_include.include?(challengeable_type) && status_condition
    end
  end

  def types_to_include(school)
    types = [BadgeTask.name]
    types += [Launch.name, Close.name] if Flipper.enabled?(:launch_module, school)
    types
  end

  def ordered_challengeable
    MilestoneChallengePosition.for_milestone(self)
      .includes(:challengeable)
      .ordered
      .map(&:challengeable)
  end

  private

  def purge_image_now
    image.attached? && image.purge
  end
end
