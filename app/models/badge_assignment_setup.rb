class BadgeAssignmentSetup
  def initialize assignment
    @assignment = assignment
    @badge_plan = assignment.badge_plan
  end

  def move_to_new_level new_level
    raise "error" unless new_level.in?(@assignment.available_levels_to_move_to) || @assignment.plan_template_level == new_level || new_level.nil?

    BadgeAssignment.transaction do
      put_placeholder_in_place if @assignment.is_requirement?

      if new_level.nil?
        @assignment.update!(plan_template_level: new_level, status_in_plan_template: "")
      else
        @badge_plan.assignments.find_by(plan_template_level_id: new_level.id, badge_id: nil, placeholder_category: @assignment.category, status_in_plan_template: "placeholder", archived_at: nil).try(:destroy!)
        @assignment.update!(plan_template_level: new_level, status_in_plan_template: "placeholder")
      end
    end
  end

  def put_placeholder_in_place
    @badge_plan.assignments.create!(
      plan_template_level: @assignment.plan_template_level, placeholder_category: @assignment.category,
      session_id: nil,
      status: "in_progress", status_in_plan_template: "placeholder"
    )
  end

  def swap_placeholder_for_existing_badge badge
    raise "error" unless @assignment.is_placeholder?
    badge.update(archived_at: nil, plan_template_level_id: @assignment.plan_template_level_id, status_in_plan_template: @assignment.status_in_plan_template, session_id: @assignment.session_id)
    @assignment.destroy
    badge
  end

  def remove_from_badge_plan
    if @assignment.is_placeholder?
      @assignment.destroy
    else
      @assignment.archive
      put_placeholder_in_place if @assignment.status_in_plan_template == "placeholder"
    end
  end
end
