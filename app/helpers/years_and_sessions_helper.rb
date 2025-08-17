module YearsAndSessionsHelper
  def current_week_in_session
    CalendarManager.new(studio: current_studio, date: current_view_date).name_for_week
  end

  def last_active_studio_session
    CalendarManager.new(studio: current_studio).last_active_session
  end

  def last_active_studio_year
    CalendarManager.new(studio: current_studio).last_active_year
  end
end
