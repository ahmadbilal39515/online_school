module StudiosHelper
  def current_studio_students_without_me
    current_studio.students.alphabetically - [current_user]
  end

  def council_member_for_current_studio? user
    user.student? && user.council_memberships.detect { |m| m.studio_id == current_studio.id }
  end

  def studio_nav_dynamic_path studio
    if current_studio && current_page?( edit_school_studio_admin_studio_path(current_school, current_studio, current_studio) )
      edit_school_studio_admin_studio_path(current_school, studio, studio)
    elsif current_studio && current_page?( school_studio_admin_categories_path(current_school, current_studio) )
      school_studio_admin_categories_path(current_school, studio)
    elsif current_studio && current_page?( school_studio_admin_users_path(current_school, current_studio) )
      school_studio_admin_users_path(current_school, studio)
    elsif current_studio && current_page?( edit_school_studio_admin_school_path(current_school, current_studio, current_school) )
      edit_school_studio_admin_school_path(current_school, studio, current_school)
    elsif current_studio && current_page?( school_studio_admin_years_path(current_school, current_studio) )
      school_studio_admin_years_path(current_school, studio)
    elsif current_studio && current_page?( school_studio_admin_studios_path(current_school, current_studio) )
      school_studio_admin_studios_path(current_school, studio)
    elsif url_include?("admin")
      school_studio_admin_users_path(current_school, studio)
    else
      url_for([current_school, studio, :directories, :studio])
    end
  end

  def def cloneable_studios
    Studio.where(id: Studio.default_studios + current_school.active_studios)
  end
end
