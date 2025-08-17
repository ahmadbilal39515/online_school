class DirectoryFacade
  def initialize school
    @school = school
  end

  def studios
    @_studios ||= @school.studios.active
  end

  def students_for studio
    studio.students.alphabetically.includes(:council_memberships)
  end

  def faculty
    if @school.id == School::MAIN_CAMPUS_ID
      admins = @school.users.admins.active
    else
      admins = @school.faculty.active
    end
  end
end
