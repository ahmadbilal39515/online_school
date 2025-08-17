module SmartGoalsHelper
  def mslp_smart_goal_form_custom_id smart_method, day
    "mslp_smart_goal_form_for_smart_method_#{ smart_method.id }_day_#{ day.wday }"
  end

  def show_points_for_smart_goal? smart_goal
    current_studio.uses_challenge_points && !smart_goal.smart_method_points_conversion.zero?
  end
end
