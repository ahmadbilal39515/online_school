module NavHelper
  def can_see_mission_control?
    current_studio.uses_challenge_points ||
    current_studio.uses_badge_planning ||
    current_studio.uses_time_based_badge_plans ||
    current_studio.uses_eagle_bucks
  end

  def nav_default_user user=nil
    user.presence || current_user.student? && current_user || accessible_students_for_current_studio.first
  end
end
