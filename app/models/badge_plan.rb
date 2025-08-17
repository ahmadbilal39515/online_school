class BadgePlan < ApplicationRecord
  belongs_to :plan_template
  belongs_to :user
  belongs_to :start_year, class_name: "Year", optional: true
  has_many :plan_template_categories, through: :plan_template, source: :category_requirements
  has_many :plan_template_assignments, through: :plan_template, source: :assignments
  has_many :assignments, class_name: "BadgeAssignment", dependent: :destroy
  has_many :template_assignments, through: :plan_template, source: :assignments
  has_many :badges, through: :assignments
  has_many :levels, through: :plan_template
  has_one :studio, through: :plan_template
  has_one :school, through: :studio

  delegate :first_name, :name, to: :user, prefix: true
  delegate :name, :category_requirements, :badge_size, to: :plan_template
  delegate :uses_time_based_badge_plans, :sessions, to: :studio, prefix: true

  validates :plan_template, presence: true
  validates :status, inclusion: ["locked", "unlocked"]

  def school_years
    return @_years unless @_years.nil?
    return [NoYear.new] unless start_year
    start = (studio.years.chronological).index(start_year)
    finish = start + number_of_years - 1
    studio_years = studio.years.includes(:sessions).chronological[start..finish]
    studio_years.push(NoYear.new) while (studio_years.size < (start..finish).size)
    @_years = studio_years
  end

  def categories
    @_categories ||= Category.where(id: plan_template_categories + assignments_with_children.map(&:category)).active
  end

  def categories_visible_for user
    return categories unless user.mentor?
    Category.where(id: categories - studio.hidden_from_mentors_categories)
  end

  def sessions
    @_sessions ||= Session.where(id: school_years.map(&:sessions).flatten).chronological
  end

  def assignments_for category, session
    assignments_with_children.select {
      |a| a.session == session && a.category == category
    }
  end

  def assignments_for_category category, simple: false
    ba = assignments_with_children.select { |a| a.category == category }
    return ba if simple
    BadgeAssignment.where(id: ba).ordered
  end

  def assignments_for_year year
    ba = assignments_with_children.select { |a| a.year == year }
    BadgeAssignment.where(id: ba).ordered
  end

  def assignments_for_category_level category, level
    assignments_with_children.select { |a| a.category == category && a.plan_template_level_id == level.id }
  end

  def assignments_for_level level
    ba = assignments_with_children.select { |a| a.plan_template_level_id == level.id }
    BadgeAssignment.where(id: ba).ordered
  end

  def requirement_total
    template_assignments.size
  end

  def locked?
    status == "locked"
  end

  def available_badges extra_badge=nil
    Badge.where(id: studio.badges.active - assignments_with_children.active.includes(:badge).map(&:badge) + [extra_badge])
  end

  def available_badges_for_category category, extra_badge=nil
    Badge.where(id: category.badges.active - assignments_with_children.active.includes(:badge).map(&:badge) + [extra_badge])
  end

  def requirements_for_category category
    template_assignments.select { |s| s.category_id == category.id }
  end

  def sync_with_plan_template
    BadgePlanSetup.new(self).sync_with_plan_template
  end

  def unscheduled_assignments
    @_unscheduled_assignments ||= assignments_with_children.select { |a| sessions.exclude?(a.session) }
  end

  def unscheduled_for_category category
    unscheduled_assignments.select { |a| a.category == category }
  end

  def unleveled_assignments
    @_unleveled_assignments ||= assignments_with_children.select { |a| a.plan_template_level.nil? }
  end

  def unleveled_assignments_for_category category
    unleveled_assignments.select { |a| a.category == category }
  end

  def update_and_sync_with_plan_template params
    BadgePlan.transaction do
      update!(params)
      sync_with_plan_template
    end
  end

  def setup_for_time_based?
    start_year.present? && number_of_years > 0
  end

  def available_plan_templates
    templates = studio.plan_templates.active
    templates.to_a.push(plan_template) if plan_template.persisted?
    return templates
  end

  private

    def assignments_with_children
      @_assignments ||= assignments.includes(:user, :plan_template_level, :category, :placeholder_category, :session, :year, badge: [image_attachment: :blob]).ordered
    end
end
