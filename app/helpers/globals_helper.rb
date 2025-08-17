module GlobalsHelper
  def current_school
    find_current_school if user_signed_in?
  end

  def current_studio
    @_current_studio ||= begin
      if Flipper.enabled?(:badge_module, current_user)
        if params[:studio_id]
          accessible_studios.find_by(random_id: params[:studio_id]) ||
            Studio.find_by(random_id: params[:studio_id]) # safe fallback
        end
      else
        accessible_studios && params[:studio_id] && accessible_studios.find_by(random_id: params[:studio_id])
      end
    end
  end

  def accessible_schools include_archived: false
    if current_user.super_admin?
      schools = School.all.alphabetically
    else
      schools = current_user.schools.alphabetically
    end
    schools = schools.active unless include_archived
    return schools
  end

  def accessible_studios
    return false unless current_user
    return @_accessible_studios unless @_accessible_studios.nil?
    if current_user.super_admin? || current_user.school_admin?
      @_accessible_studios ||= current_school.studios.active.alphabetically
    elsif current_user.mentor?
      @_accessible_studios ||= current_school.studios.where(id: current_user.mentorships_as_mentor.first.studio)
    else
      @_accessible_studios ||= current_user.studios_for(current_school).active.alphabetically
    end
  end

  def accessible_studios_size
    @_accessible_studios_size ||= accessible_studios && accessible_studios.size
  end

  def accessible_students_for_current_studio
    return false unless current_user
    return @_accessible_students_for_current_studio unless @_accessible_students_for_current_studio.nil?
    if current_user.student? || current_user.admin_role?
      @_accessible_students_for_current_studio ||= current_studio.students.alphabetically
    elsif current_user.mentor?
      @_accessible_students_for_current_studio ||= current_studio.students & current_user.mentees
    end
  end

  def active_studio
    current_studio.presence || current_school.studios.try(:first)
  end

  def current_studio_root_path
    [current_school, current_studio, :directories, :studio]
  end

  def current_studio_latest_survey_task
    @_current_studio_latest_survey_task ||= current_studio.survey_tasks.published.by_due_date.first
  end

  private

    def find_current_school
    if controller_path == "schools"
      @_school ||= accessible_schools(include_archived: current_user.admin_role?).find_by(random_id: params[:id])
    else
      @_school ||= (
        accessible_schools(include_archived: current_user.admin_role?).find_by(random_id: params[:school_id]) ||
        current_user.school_enrollments.order(:created_at).first&.school
      )
    end
  end
end