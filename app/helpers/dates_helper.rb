module DatesHelper
  def formatted_date date
    if date.present?
      date.strftime("%b %e, %Y")
    else
      ""
    end
  end

  def today? day, date
    Time.current.day == day && date.between?(Time.current.beginning_of_week.to_date, Time.current.end_of_week.to_date)
  end

  def current_view_date
    Time.zone.parse(params[:date] || Time.current.beginning_of_day.to_s).to_date
  end
end
