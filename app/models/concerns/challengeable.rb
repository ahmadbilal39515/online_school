module Challengeable
  extend ActiveSupport::Concern

  included do
    include Orderable

    has_one :challenge, as: :challengeable, dependent: :destroy
    has_one :studio, through: :challenge
    has_one :school, through: :studio
    has_many :submissions, through: :challenge

    delegate :formatted_due_date, :due_date, :due_date_for, :creator, :creator_id, :random_id, :studio, :archived?,
             :submission_by, :required, :optional?, :can_have_custom_due_dates,
             :can_have_points_claimed, :student_scheduled?, :not_yet_scheduled?,
             :guide_notes, :mentor_notes, :category_name, :number_of_peer_approvals_required,
             :has_soft_deadline, :assignees, :assignee_ids, :challenge_assignments, :avg_rating,
             :quick_link, :can_have_submission_content, to: :challenge
    delegate :archive, :unarchive, :status, :draft?, :published?, :submissions, :submissions_count, :is_rateable, to: :challenge
    delegate :updated_at, :id, to: :challenge, prefix: true

    def self.active
      joins(:challenge).merge(Challenge.active)
    end

    def self.active_and_draft
      joins(:challenge).merge(Challenge.active_and_draft)
    end
  end

  def challenge
    super || NoChallenge.new
  end

  def type
    self.class.name
  end

  def overdue
    due_date.present? && (Time.zone.now > due_date)
  end

  def to_param
    random_id
  end

  def show_template
    "defaults/show"
  end

  def copiable?
    true
  end

  def editable?
    true
  end

  def allows_for_submission_content?
    true
  end

  def cloner_class
    DefaultChallengeCloner
  end

  def milestone_position
    defined?(super) ?  super : 0
  end

  def position
    defined?(super) ?  super : 0
  end

  def locked?
    defined?(super) ?  super : false
  end

  def points_target
    defined?(super) ?  super : nil
  end

  def points_instructions
    defined?(super) ?  super : nil
  end

 def prev_challenge
    try(:prev_item)&.challenge
  end

  def next_challenge
    try(:next_item)&.challenge
  end

  def local_archive_procedures
    nil
  end

  def student_created?
    false
  end

  def active_through_tree? **options
    true
  end

  def allows_peer_approvals
    true
  end

  def notifiable_path host:
    Rails.application.routes.url_helpers.school_studio_progress_user_challenge_path(school, studio, host, random_id)
  end

  def should_touch_studio
    true
  end

  def should_touch_creator
    false
  end
end
