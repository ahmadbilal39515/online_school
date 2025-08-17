class NoYear
  def dates_to_s
    ""
  end

  def persisted?
    false
  end

  def sessions
    Session.none
  end

  def weeks_of_the_school_year
    []
  end

  def start_date
    nil
  end

  def end_date
    nil
  end
end
