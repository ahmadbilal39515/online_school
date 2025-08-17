class SchoolsController < ApplicationController
  def show
    if current_user.student?
      if @primary_studio
        tracker_type = @primary_studio.elementary? ? :daily : :weekly
        redirect_to([current_school, @primary_studio, :progress, current_user, :tracker, tracker_type])
      end
    elsif current_user.admin_role?
      redirect_to([current_school, default_studio, :directories, :studio]) if default_studio.present?
    elsif current_user.mentor?
      redirect_to [current_school, current_user.mentorships_as_mentor.first.studio, :progress, current_user.mentees.first, :tracker, :weekly]
    end
  end

  private

    def default_studio
      @_default_studio ||= @primary_studio || current_school.active_studios.last
    end
end
