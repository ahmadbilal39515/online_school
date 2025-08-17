class BadgePlanSetup
  attr_accessor :badge_plan, :plan_template

  def initialize badge_plan
    @badge_plan = badge_plan
    @plan_template = badge_plan.plan_template
  end

  def from_default studio
    return nil unless studio.plan_templates.default.present? && badge_plan.user.student?
    BadgePlan.transaction do
      badge_plan.assign_attributes({ status: "unlocked", plan_template: studio.plan_templates.default.first })
      badge_plan.save!
      badge_plan.sync_with_plan_template
      badge_plan
    end
  end

  def sync_with_plan_template
    # WARNING: This method randomly shuffles badge assignments between levels for Eagles.

    BadgePlan.transaction do
      @badge_plan.assignments.update_all(plan_template_level_id: nil, status_in_plan_template: "")
      remove_unnecessary_placeholders
      add_all_required_badges_from_plan_template_to_badge_plan
      sync_placeholders_from_plan_template_to_badge_plan
      assign_extra_badges_to_levels
    end
  end

  def addition_of_badge_to_plan_template badge, category, plan_template_level
    if badge.nil?
      @badge_plan.assignments.create!(badge: nil, plan_template_level: plan_template_level, placeholder_category: category, status: "in_progress", status_in_plan_template: "placeholder")
      move_assignment_to_level_if_available(@badge_plan.assignments_for_category(category).filled.without_level.last)
      return
    end

    if assignment = @badge_plan.assignments.find_by(badge_id: badge.id)
      assignment.put_placeholder_in_place if assignment.is_requirement?
      assignment.update!(plan_template_level: plan_template_level, placeholder_category: category, status_in_plan_template: "required")
      assignment.update!(archived_at: nil, session_id: nil) if assignment.archived_at
    else
      @badge_plan.assignments.create!(badge: badge, plan_template_level: plan_template_level, placeholder_category: category, status: "in_progress", status_in_plan_template: "required")
    end
  end

  def deletion_of_badge_from_plan_template badge, category, plan_template_level
    return unless assignment = @badge_plan.assignments.filled.find_by(badge: badge) || @badge_plan.assignments_for_category_level(category, plan_template_level).detect { |a| a.badge_id.nil? } || @badge_plan.assignments_for_category_level(category, plan_template_level).last

    if assignment.is_placeholder? && assignment.unscheduled?
      assignment.destroy!
    else
      assignment.update!(plan_template_level: nil, status_in_plan_template: "")
    end
  end

  def move_assignment_to_level_if_available assignment
    return unless assignment
    assignment.move_to_new_level(assignment.available_levels_to_move_to.first) if assignment.available_levels_to_move_to.present?
  end

  private

    def add_all_required_badges_from_plan_template_to_badge_plan
      @badge_plan.plan_template_assignments.where.not(badge_id: nil).includes(:badge, :category, :plan_template_level).each do |assignment_with_badge|
        addition_of_badge_to_plan_template(assignment_with_badge.badge, assignment_with_badge.category, assignment_with_badge.plan_template_level)
      end
    end

    def sync_placeholders_from_plan_template_to_badge_plan
      @badge_plan.plan_template_categories.each do |category|
        @badge_plan.levels.each do |level|
          match_placeholders_for_category_level(category, level)
        end
      end
    end

    def match_placeholders_for_category_level category, level
      differential = @plan_template.assignments_for(category, level).size - @badge_plan.assignments_for_category_level(category, level).size
      if differential > 0
        differential.times { |i| @badge_plan.assignments.create!(plan_template_level: level, placeholder_category: category, status: "in_progress", status_in_plan_template: "placeholder") }
      elsif differential < 0
        differential.abs.times { |i| @badge_plan.assignments.placeholders.where(plan_template_level: level, placeholder_category: category, badge_id: nil).last.try(:destroy) }
      end
    end

    def remove_unnecessary_placeholders
      @badge_plan.assignments.where(badge_id: nil, session_id: nil, plan_template_level_id: nil).destroy_all
    end

    def assign_extra_badges_to_levels
      badge_plan_reload = BadgePlan.find(@badge_plan.id)

      badge_plan_reload.assignments.filled.without_level.active.order(status: :asc).by_session_start_at.each do |assignment|
        move_assignment_to_level_if_available(assignment)
      end
    end
end
