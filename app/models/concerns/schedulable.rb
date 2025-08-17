module Schedulable
  extend ActiveSupport::Concern

  def schedule_challenges(launch_start_date:, challenge_start_date:, close_start_date:, delivery_days:)
    valid_days = Date::DAYNAMES.map(&:downcase).rotate.freeze
    delivery_days = Array(delivery_days).map(&:downcase) & valid_days

    return if delivery_days.empty?

    challenges
      .includes(:challengeable)
      .where(challengeable_type: ["BadgeTask", "Launch", "Close"])
      .to_a
      .sort_by { |c| [c.scheduled_day || Float::INFINITY, c.challengeable&.position || Float::INFINITY] }
      .each do |challenge|

      next if challenge.scheduled_day.blank?

      start_date = auto_schedule_start_date_for(
        challenge.challengeable_type,
        launch_start_date,
        close_start_date,
        challenge_start_date
      )

      due_date = calculate_due_date(
        start_date,
        challenge.scheduled_day,
        delivery_days,
        challenge
      )

      challenge.update_column(:due_date, due_date)
    end
  end

  private

  def auto_schedule_start_date_for(type, launch_start, close_start, challenge_start)
    case type
    when "Launch"
      launch_start
    when "BadgeTask", "Close"
      challenge_start || close_start
    else
      Date.today
    end
  end

  def calculate_due_date(start_date, scheduled_day, delivery_days, challenge)
    return nil if start_date.nil? || scheduled_day.nil? || delivery_days.blank?

    start_date = start_date.to_date
    delivery_days_wdays = delivery_days.map { |day| convert_to_wday(day) }.compact.sort

    due_date =
      if scheduled_day >= 0
        calculate_positive_due_date(start_date, scheduled_day, delivery_days_wdays)
      else
        calculate_negative_due_date(start_date, scheduled_day, delivery_days_wdays)
      end

    due_date ? build_scheduled_time(due_date, challenge) : nil
  end

  def calculate_positive_due_date(start_date, scheduled_day, delivery_days_wdays)
    valid_days = []
    date = start_date

    while valid_days.size < scheduled_day
      valid_days << date if delivery_days_wdays.include?(date.wday)
      date += 1.day
    end

    valid_days.last
  end

  def calculate_negative_due_date(start_date, scheduled_day, delivery_days_wdays)
    valid_days = []
    date = start_date

    while valid_days.size < scheduled_day.abs + 1
      valid_days << date if delivery_days_wdays.include?(date.wday)
      date -= 1.day
    end

    valid_days.last
  end

  def build_scheduled_time(due_date, challenge)
    timestamp = scheduled_timestamp_for(challenge)

    Time.zone.local(
      due_date.year,
      due_date.month,
      due_date.day,
      timestamp.hour,
      timestamp.min
    )
  end

  def scheduled_timestamp_for(challenge)
    case challenge.challengeable.type
    when BadgeTask.name
      challenge.badge.challenge_auto_schedule_start_date
    when Launch.name
      challenge.badge.launch_auto_schedule_start_date
    when Close.name
      challenge.badge.close_auto_schedule_start_date
    end
  end

  def convert_to_wday(day)
    case day.downcase
    when 'sunday' then 0
    when 'monday' then 1
    when 'tuesday' then 2
    when 'wednesday' then 3
    when 'thursday' then 4
    when 'friday' then 5
    when 'saturday' then 6
    else nil
    end
  end
end
