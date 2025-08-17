class WeekFactory
  attr_accessor :start_date, :end_date, :session

  def initialize start_date:, end_date:, **options
    @start_date = start_date
    @end_date = end_date
    @session = options[:session]
  end

  def get_weeks
    array, week_start, index = [], start, 1
    while week_start < finish
      array << OpenStruct.new(start_date: week_start, end_date: week_start.end_of_week, session: session, index: index)
      index += 1
      week_start = week_start.next_week
    end
    return array
  end

  private

    def start
      start_date.beginning_of_week
    end

    def finish
      end_date.end_of_week
    end
end
