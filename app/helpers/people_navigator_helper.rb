module PeopleNavigatorHelper
  def current_user_scope?
    current_user.random_id == params[:user_id] ||
    ( controller_name == "results" && current_user.random_id == params[:id] )
  end

  def user_scope? user, active_user: nil
    user.random_id.in? [params[:user_id], params[:id], params[:user], (active_user && active_user.random_id)]
  end

  def accessible_students_for_current_studio
    return [] unless current_studio
  
    current_studio.users.students.active.alphabetically
  end

  def people_nav_prev_user user
    index = accessible_students_for_current_studio.index(user).to_i - 1
    return nil if index < 0
    user = accessible_students_for_current_studio[index]
  end

  def people_nav_next_user user
    index = accessible_students_for_current_studio.index(user).to_i + 1
    user = accessible_students_for_current_studio[index]
  end

  def people_nav_dynamic_path user, options: nil
    if url_include?("tracker") && url_include?("weeklies")
      school_studio_progress_user_tracker_weekly_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("tracker") && url_include?("dailies")
      school_studio_progress_user_tracker_daily_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("progress") && url_include?("challenges")
      school_studio_progress_user_challenge_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("badge_libraries")
      school_studio_progress_user_badge_library_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("schedule")
      school_studio_progress_user_badge_plan_schedule_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("progress") && url_include?("badges")
      school_studio_progress_user_badge_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("progress") && url_include?("badge_plans") && !url_include?("schedule")
      school_studio_progress_user_badge_plan_progress_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("progress") && url_include?("dashboards")
      school_studio_progress_user_dashboard_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("cash") && url_include?("users")
      school_studio_cash_user_path(current_school, current_studio, user, request.query_parameters)
    elsif url_include?("surveys") && url_include?("results")
      school_studio_surveys_challenge_result_path(current_school, current_studio, options[:survey], user, request.query_parameters)
    elsif url_include?("mentors")
      school_studio_mentors_user_mentor_path(current_school, current_studio, user, current_user, request.query_parameters)
    else
      request.query_parameters.merge( user: user.random_id )
    end
  end
end
