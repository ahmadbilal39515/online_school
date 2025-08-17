class PointCalculator
  attr_accessor :points_type, :challenges, :submissions, :challenges_excluded_from_target_points

  def initialize points_type:, challenges: nil, submissions: nil, **options
    raise IncorrectPointsType unless points_type.in?(["earned", "target"])
    @points_type = points_type
    @challenges = challenges
    @submissions = submissions
    @challenges_excluded_from_target_points = options[:challenges_excluded_from_target_points]
  end

  def call
    if points_type == "earned"
      earned_points
    elsif points_type == "target"
      target_points
    end
  end

  private

    def earned_points
      return 0 if filtered_submissions.nil?
      points_array = filtered_submissions.map(&:verified_points).reject(&:nil?)
      points_array.inject(0){ |sum, x| sum + x }
    end

    def target_points
      return 0 if filtered_challenges_for_target_points.nil?
      points_array = filtered_challenges_for_target_points.map(&:points_target).reject(&:nil?)
      points_array.inject(0){ |sum, x| sum + x }
    end

    def filtered_challenges_for_target_points
      @_filtered_challenges_for_target_points ||= filtered_challenges - optional_challenges - challenges_excluded_from_target_points.to_a
    end

    def filtered_challenges
      @_filtered_challenges ||= challenges
    end

    def filtered_submissions
      return submissions unless challenges
      @_filtered_submissions ||= submissions.select { |s| s.challenge_id.in?(filtered_challenges.map(&:id)) }
    end

    def optional_challenges
      @_optional_challenges ||= ChallengesFilter.new(challenges).call({required: false})
    end
end
