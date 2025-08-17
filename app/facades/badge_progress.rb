class BadgeProgress
  attr_accessor :badge, :user, :badge_assignment

  def initialize badge:, user:, badge_assignment: nil
    @badge = badge
    @user = user
    @badge_assignment = badge_assignment
  end

  def available?
    badge && challenges.present? && submissions.present?
  end

  def percentage round: 1
    return 100 if badge_assignment && badge_assignment.earned?
    return 0 unless denominator && denominator > 0
    ((numerator / denominator.to_f) * 100).round(round)
  end

  def type
    if do_all_challenges_have_target_points?
      "target_points"
    else
      "challenges"
    end
  end

  def numerator
    if type == "target_points"
      submissions_target_points_total
    else
      submissions.size
    end
  end

  def denominator
    if type == "target_points"
      challenge_target_points_total
    else
      challenges.size
    end
  end

  def for_milestone milestone, round: 0
    return 0 unless milestone_denominator(milestone) && milestone_denominator(milestone) > 0
    ((milestone_numerator(milestone) / milestone_denominator(milestone).to_f) * 100).round(round)
  end

  def milestone_numerator milestone
    if type == "target_points"
      milestone_submissions(milestone).map(&:challenge_id).map { |c_id| challenges.detect { |c| c.id == c_id }.points_target  }.inject(0){ |sum, x| sum + x }
    else
      milestone_submissions(milestone).size
    end
  end

  def milestone_denominator milestone
    if type == "target_points"
      milestone_challenges(milestone).map(&:points_target).inject(0){ |sum, x| sum + x }
    else
      milestone_challenges(milestone).size
    end
  end

  def challenges
    @_challenges ||= badge.active_challenges.required.includes(:challengeable, :parent)
  end

  def submissions
    @_submissions ||= user.submissions.where(challenge: challenges)
  end

  private
    def do_all_challenges_have_target_points?
      @_do_all_challenges_have_target_points ||= challenges.detect { |c| c.points_target.nil? }.nil?
    end

    def submissions_target_points_total
      submissions.map(&:challenge_id).map { |c_id| challenges.detect { |c| c.id == c_id }.points_target  }.inject(0){ |sum, x| sum + x }
    end

    def challenge_target_points_total
      challenges.map(&:points_target).inject(0){ |sum, x| sum + x }
    end

    def milestone_challenges milestone
      challenges.select { |c| c.parent_type == "Milestone" && c.parent_id == milestone.id }
    end

    def milestone_submissions milestone
      submissions.select { |s| s.challenge_id.in? milestone_challenges(milestone).map(&:id) }
    end
end
