class SetAsPrimariesController < ApplicationController
  def create
    studio_enrollment.set_as_primary
    redirect_to current_school, notice: "#{ current_studio.name } has been saved as your primary studio."
  end

  private

  def studio_enrollment
    @studio_enrollment ||= StudioEnrollment.find_or_create_by!(
      studio: current_studio,
      school_enrollment: school_enrollment_for_current_user
    )
  end

  def school_enrollment_for_current_user
    @school_enrollment_for_current_user ||=
      current_user.school_enrollments.find_or_create_by!(school: current_school)
  end
end
