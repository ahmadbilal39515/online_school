class CalendarManager
  attr_accessor :studio, :date

  def initialize studio:, date: nil
    @studio = studio
    @date = date.presence || Time.current.to_date
  end

  def current_session
    studio.sessions.detect { |s| date.between?(s.start_date.beginning_of_week, s.end_date.end_of_week) }
  end

  def current_year
    studio.years.detect { |y| date.between?(y.start_date, y.end_date) }
  end

  def last_active_session
    current_session || last_session || NoSession.new
  end

  def last_active_year
    current_year || last_year || NoYear.new
  end

  def weeks_of_the_school_year up_to_today: false
    weeks = last_active_year.sessions.map(&:weeks).flatten
    weeks = weeks.select { |w| w.start_date <= Date.current } if up_to_today
    weeks
  end

  def name_for_week
    if current_session
      "Session #{ current_session.chronological_index }, Week #{ week_number }"
    else
      "No session in progress"
    end
  end

  private

    def last_session
      studio.sessions.where("sessions.end_date < ?", date).try(:last)
    end

    def last_year
      studio.years.where("years.end_date < ?", date).try(:last)
    end

    def week_number
      (date - current_session.start_date.beginning_of_week.to_date).to_i / 7 + 1
    end
end
