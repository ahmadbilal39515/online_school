class BadgeTask < ApplicationRecord
  include Challengeable
  include Sortable
  include RerunBadgeScheduler

  belongs_to :milestone, touch: true
  has_one :badge, through: :milestone
  has_one :category, through: :badge
  has_one :milestone_challenge_position, as: :challengeable, dependent: :destroy

  delegate :name, to: :badge, prefix: true
  delegate :position, to: :milestone, prefix: true

  validates :milestone_id, presence: true

  acts_as_list scope: :milestone, top_of_list: 1

  scope :by_position, -> { order(position: :asc) }

  after_create :add_position_record

  def prev_challenge
    prev_item if is_a?(BadgeTask)
  end

  def next_challenge
    next_item if is_a?(BadgeTask)
  end

  def locked?
    false
  end

  def local_archive_procedures
    remove_from_list
    # Destroy the milestone_challenge_position record because position needed to be null
    milestone_challenge_position&.destroy
  end


  def active_through_tree?
    return false if badge.trash? || milestone.archived?
    return true
  end

   private

    def ordered_badge_tasks(drafts: false)
      use_drafts = Current.user&.admin_role? ? true : drafts
      @_mbts ||= badge.ordered_badge_tasks(drafts: use_drafts)
    end
end
