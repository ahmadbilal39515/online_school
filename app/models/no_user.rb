class NoUser
  def nickname
    "Guest User"
  end

  def initialize
  end

  def id
    nil
  end

  def random_id
    ""
  end

  def studio_ids
    []
  end

  def avatar
    OpenStruct.new(attached?: false)
  end

  def can_edit_history
    false
  end

  def admin_role?
    false
  end

  def student?
    false
  end

  def guide?
    false
  end

  def mentor?
    false
  end

  def school_admin?
    false
  end

  def super_admin?
    false
  end

  def active?
    false
  end

  def studios_for school
    Studio.none
  end

  def flipper_id
    "NoUser:#{object_id}"
  end
end
