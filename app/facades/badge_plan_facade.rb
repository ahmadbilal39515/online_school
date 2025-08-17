class BadgePlanFacade
  attr_reader :badge_plan, :year

  delegate :user, :default_view, to: :badge_plan
  delegate :first_name, :name, to: :user, prefix: true
  delegate :name, :school_years, :levels, :locked?, :badge_size,
            to: :badge_plan, prefix: true
  delegate :index, to: :year, prefix: true

  def initialize badge_plan, year=nil
    @badge_plan = badge_plan
    @year = year
  end

  def submission_status_for badge_task
    badge_task.challenge_id.in?(submissions.pluck(:challenge_id)) ? "completed" : ""
  end

  def badge_assignment
    badge.assignments.find_by(badge_plan: user.badge_plans) || NoBadgeAssignment.new(badge: badge, user: user)
  end

  def submission
    badge_assignment.submission || BadgeSubmission.new(badge_assignment: badge_assignment)
  end

  def date
    nil
  end

  def year_index
    badge_plan_school_years.index(@year) + 1
  end

  private

    def submissions
      @_submissions ||= Submission.where(user: user, challenge: badge.challenges)
    end
end
