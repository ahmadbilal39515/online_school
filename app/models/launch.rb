class Launch < ApplicationRecord
  include Challengeable
  include Sortable
  include RerunBadgeScheduler

  belongs_to :milestone, touch: true
  has_one :badge, through: :milestone
  has_and_belongs_to_many :tags
  belongs_to :intent_category, optional: true
  belongs_to :raise_category, optional: true
  has_and_belongs_to_many :tags
  has_one :category, through: :badge
  has_one :milestone_challenge_position, as: :challengeable, dependent: :destroy

  delegate :name, to: :badge, prefix: true
  delegate :position, to: :milestone, prefix: true
  validates :milestone_id, presence: true

  scope :by_position, -> { order(position: :asc) }

  has_one :raise_intent, -> { where(intent_type: "raise") },
          class_name: "SpeechIntent",
          as: :intentable,
          dependent: :destroy

  has_one :inspire_intent, -> { where(intent_type: "inspire") },
          class_name: "SpeechIntent",
          as: :intentable,
          dependent: :destroy

  after_create :add_position_record

  def prev_challenge
    prev_item if is_a?(Launch)
  end

  def next_challenge
    next_item if is_a?(Launch)
  end

  def update_intent(intent_type, intent_value)
    return if intent_value.blank?
    intent = send("#{intent_type}_intent") || SpeechIntent.find_or_create_by(intentable: self, intent_type: intent_type.to_s)
    intent.name = intent_value
    intent.save
  end

  def local_archive_procedures
    # Destroy the milestone_challenge_position record because position needed to be null
    milestone_challenge_position&.destroy
  end

  def active_through_tree?
    return false if badge.trash? || milestone.archived?
    return true
  end

  def update_tags(tag_ids)
    tag_ids = tag_ids || []

    tag_ids = Array(tag_ids).reject(&:blank?)

    valid_tag_ids = tag_ids.select { |id| id.match?(/^\d+$/) }.map(&:to_i).select { |id| id > 0 && Tag.exists?(id) }
    custom_tag_names = tag_ids.reject { |tag| tag.match?(/^\d+$/) }.map(&:strip).uniq

    custom_tag_ids  = custom_tag_names.map { |tag_name| Tag.find_or_create_by(name: tag_name).id }

    all_tag_ids = (valid_tag_ids + custom_tag_ids ).uniq

    all_tag_ids
  end

  private

    def ordered_launches(drafts: false)
      use_drafts = Current.user&.admin_role? ? true : drafts
      @_launches ||= badge.ordered_launches(drafts: use_drafts)
    end
end
