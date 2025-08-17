class ChallengesFilter
  attr_accessor :challenges, :user

  def initialize challenge_finder_array, user: nil
    @challenges = challenge_finder_array.presence || Challenge.none
    @user = user
  end

  def call(options = {})
  options = options.to_h if options.respond_to?(:to_h)
  filtered = challenges
  filtered = filtered.select { |c| c.challengeable_type == options[:type] } if options[:type]
  filtered = filtered.select { |c| c.challengeable_type != options[:except_type] } if options[:except_type]
  filtered = filtered.select { |c| c.due_date_for(user).between? options[:day].in_time_zone.beginning_of_day, options[:day].in_time_zone.end_of_day } if options[:day]
  filtered = filtered.select { |c| c.due_date_for(user).between? options[:date_range].first, options[:date_range].last } if options[:date_range]
  filtered = filtered.select { |c| c.category == options[:category] } if options[:category]
  filtered = filtered.select { |c| c.challengeable_type == "Launch" && [options[:launch]].flatten.include?(c.launch) } if options[:launch]
  filtered = filtered.select { |c| c.challengeable_type == "BadgeTask" && [options[:badge]].flatten.include?(c.badge) } if options[:badge]
  filtered = filtered.select { |c| c.challengeable_type == "Close" && [options[:close]].flatten.include?(c.close) } if options[:close]
  filtered = filtered.select { |c| c.smart_method == options[:smart_method] } if options[:smart_method]
  filtered = filtered.select { |c| c.required == options[:required] } if !options[:required].nil?
  filtered = filtered.select { |c| c.creator_id == options[:creator].id } if !options[:creator].nil?
  filtered = filtered.map(&:challengeable) if options[:return_challengeables]

  filtered.sort_by do |challenge|
    [
      challenge.due_date || Time.zone.now,
      type_sort_order(challenge)
    ]
  end
end

  def type_sort_order(challenge)
    type = challenge.respond_to?(:challengeable_type) ? challenge.challengeable_type : nil

    case type
    when "Launch"
      0
    when "BadgeTask"
      1
    when "Close"
      2
    when "SmartGoal"
      3
    else
      4
    end
  end
end
