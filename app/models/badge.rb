class Badge < ApplicationRecord
  include RandomId, Statusable, Orderable, Rateable, Cloneable, ChallengesDateshiftable, Schedulable, NetworkStudioFilterable

  attr_accessor :launch_auto_schedule_start_date_time,
              :challenge_auto_schedule_start_date_time,
              :close_auto_schedule_start_date_time

  has_one_attached :image, dependent: false

  belongs_to :category, touch: true
  belongs_to :creator, class_name: "User", optional: true
  belongs_to :studio, touch: true

  has_many :milestones, -> { by_position }, dependent: :destroy
  has_many :active_milestones, -> { active.by_position }, dependent: :destroy, class_name: "Milestone"
  has_many :challenges, through: :milestones
  has_many :active_challenges, -> { active }, through: :active_milestones, source: :challenges
  has_many :assignments, class_name: "BadgeAssignment"
  has_many :subscribers, -> { active.alphabetically }, through: :assignments, source: :user
  has_many :plan_template_assignments, class_name: "PlanTemplateBadgeAssignment", dependent: :destroy
  has_many :plan_templates, through: :plan_template_assignments
  has_one :school, through: :studio

  validates :name, presence: true

  delegate :name, :archived?, :active?, to: :category, prefix: true

  before_validation :merge_datetime_fields

  def unscheduleble?
    challenge_auto_schedule_start_date.present? ||
      launch_auto_schedule_start_date.present? ||
      close_auto_schedule_start_date.present?
  end

  def trashable?
    subscribers.empty? && plan_template_assignments.empty?
  end

  def formatted_due_date
    launch_auto_schedule_start_date.present? ? launch_auto_schedule_start_date.strftime('%Y-%m-%dT%H:%M') : ''
  end

  def formatted_challenge_due_date
    challenge_auto_schedule_start_date.present? ? challenge_auto_schedule_start_date.strftime('%Y-%m-%dT%H:%M') : ''
  end

  def due_date
    launch_auto_schedule_start_date || challenge_auto_schedule_start_date || close_auto_schedule_start_date
  end

  def last_copied_at
    Badge.where(clone_source_id: id).order(created_at: :desc).limit(1).pluck(:created_at).first
  end

   def ordered_badge_tasks(drafts: false)
    if drafts
      @_ordered_badge_tasks ||= milestones.includes(:badge_tasks).map(&:active_and_draft_badge_tasks).flatten
    else
      @_ordered_badge_tasks ||= milestones.includes(:badge_tasks).map(&:active_badge_tasks).flatten
    end
  end

  def ordered_launches(drafts: false)
    if drafts
      @_ordered_launches ||= milestones.includes(:launches).map(&:active_and_draft_launches).flatten
    else
      @_ordered_launches ||= milestones.includes(:launches).map(&:active_launches).flatten
    end
  end

  def ordered_closes(drafts: false)
    if drafts
      @_ordered_closes ||= milestones.includes(:closes).map(&:active_and_draft_closes).flatten
    else
      @_ordered_closes ||= milestones.includes(:closes).map(&:active_closes).flatten
    end
  end

  def launch_auto_schedule_start_date_time
    if launch_auto_schedule_start_date.present?
      launch_auto_schedule_start_date.strftime("%H:%M")
    else
      nil
    end
  end

  def launch_auto_schedule_start_date_time=(time_str)
    if time_str.present? && launch_auto_schedule_start_date.present?
      date = launch_auto_schedule_start_date.to_date.to_s
      self.launch_auto_schedule_start_date = Time.zone.parse("#{date} #{time_str}")
    end
  end

  def challenge_auto_schedule_start_date_time
    if challenge_auto_schedule_start_date.present?
      challenge_auto_schedule_start_date.strftime("%H:%M")
    else
      nil
    end
  end

  def challenge_auto_schedule_start_date_time=(time_str)
    if time_str.present? && challenge_auto_schedule_start_date.present?
      date = challenge_auto_schedule_start_date.to_date.to_s
      self.challenge_auto_schedule_start_date = Time.zone.parse("#{date} #{time_str}")
    end
  end

  def close_auto_schedule_start_date_time
    if close_auto_schedule_start_date.present?
      close_auto_schedule_start_date.strftime("%H:%M")
    else
      nil
    end
  end

  def close_auto_schedule_start_date_time=(time_str)
    if time_str.present? && close_auto_schedule_start_date.present?
      date = close_auto_schedule_start_date.to_date.to_s
      self.close_auto_schedule_start_date = Time.zone.parse("#{date} #{time_str}")
    end
  end

  def merge_datetime_fields
    merge_schedule_datetime(:launch_auto_schedule_start_date)
    merge_schedule_datetime(:challenge_auto_schedule_start_date)
    merge_schedule_datetime(:close_auto_schedule_start_date)
  end

  def merge_schedule_datetime(field)
    time_value = send("#{field}_time")
    date_value = send(field)

    return if date_value.blank? || time_value.blank?

    begin
      combined = Time.zone.parse("#{date_value} #{time_value}")
      send("#{field}=", combined)
    rescue ArgumentError
      # Skip invalid input
    end
  end
end
