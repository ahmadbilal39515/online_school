module SurveyNavigatorHelper
  def current_survey_scope? survey
    survey.random_id == params[:id] || survey.random_id == params[:challenge_id]
  end

  def survey_nav_prev survey
    index = survey_nav_available_surveys.index(survey).to_i - 1
    return nil if index < 0
    survey = survey_nav_available_surveys[index]
  end

  def survey_nav_next survey
    index = survey_nav_available_surveys.index(survey).to_i + 1
    survey = survey_nav_available_surveys[index]
  end

  def survey_nav_available_surveys
    @_accessible_surveys_for_current_studio ||= current_user.admin_role? ? current_studio.survey_tasks.active_and_draft.by_due_date : current_studio.survey_tasks.active.by_due_date
  end

  def survey_nav_dynamic_path survey, **options
    if url_include?("surveys") && url_include?("challenges")
      school_studio_surveys_challenge_path(current_school, current_studio, survey)
    elsif url_include?("surveys") && url_include?("results")
      school_studio_surveys_challenge_result_path(current_school, current_studio, survey, params[:id])
    elsif url_include?("surveys") && url_include?("reports") && current_user.admin_role?
      school_studio_surveys_challenge_reports_avg_rating_path(current_school, current_studio, survey)
    elsif url_include?("surveys") && url_include?("reports") && current_user.student?
      school_studio_surveys_challenge_reports_reviews_path(current_school, current_studio, survey)
    end
  end
end
