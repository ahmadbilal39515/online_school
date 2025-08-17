module BadgePlanHelper
  def add_badge_assignment_id year=nil, category=nil, level=nil
    year = year.presence || OpenStruct.new(id: 0)
    category = category.presence || OpenStruct.new(id: 0)
    level = level.presence || OpenStruct.new(id: 0)
    "add_badge_assignment_year_" + year.id.to_s + "_category_" + category.id.to_s + "_level_" + level.id.to_s
  end

  def add_plan_template_assignment_id category, level
    "add_plan_template_assignment_category_" + category.id.to_s + "_level_" + level.id.to_s
  end

  def badge_assignment_icon full_status, is_extra: false
    return '<i data-feather="star" stroke-width="3" class="yellow yellow-fill"></i>'.html_safe if full_status.in?(["approved"]) && is_extra
    return '<i data-feather="check" stroke-width="3"></i>'.html_safe if full_status.in?(["approved", "transfer"])
    return '<i data-feather="more-horizontal" stroke-width="3"></i>'.html_safe if full_status == "in_review"
    return '<i data-feather="alert-octagon" stroke-width="3"></i>'.html_safe if full_status == "overdue"
    return '<i data-feather="x" stroke-width="3"></i>'.html_safe if full_status == "denied"
    return '<i data-feather="minus" stroke-width="3"></i>'.html_safe if full_status == "not_yet_started"
  end

  def default_badge_plan_view_for badge_plan
    if badge_plan && ( badge_plan.default_view == "schedule" || (current_studio.uses_time_based_badge_plans && badge_plan.default_view != "progress") )
      redirect_to school_studio_progress_user_badge_plan_schedule_path(current_school, current_studio, badge_plan.user)
    else
      redirect_to school_studio_progress_user_badge_plan_progress_path(current_school, current_studio, badge_plan.user)
    end
  end
end
