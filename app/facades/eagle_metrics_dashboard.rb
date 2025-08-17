class EagleMetricsDashboard
  attr_reader :studio, :user, :viewer

  delegate :first_name, :name, :id, to: :user, prefix: true
  delegate :levels, :categories, to: :badge_plan, prefix: true

  def initialize studio:, user:, viewer:
    @studio = studio
    @user = user
    @viewer = viewer
  end

  def active?
    year.persisted?
  end

  def weeks_of_the_school_year
    @_weeks ||= CalendarManager.new(studio: studio).weeks_of_the_school_year(up_to_today: true)
  end

  def weekly_points_per_category
    categories.map { |c| { name: c.name, data: category_points_per_week(c) } }
  end

  def badges_earned_vs_planned_per_session
    [
      { name: "Scheduled", data: BadgePlanAnalytics.new( badge_plan ).running_count("scheduled") },
      { name: "Earned", data: BadgePlanAnalytics.new( badge_plan ).running_count("earned") }
    ]
  end

  def eagle_bucks_asked_vs_asked_of
    [
      { name: "I asked of others", data: CashAnalytics.new( user: user, studio: studio, date_range: year.start_date..year.end_date ).weekly_asked_of(of: "others", weeks: weeks_of_the_school_year) },
      { name: "Others asked of me", data: CashAnalytics.new( user: user, studio: studio, date_range: year.start_date..year.end_date ).weekly_asked_of(of: "them", weeks: weeks_of_the_school_year) }
    ]
  end

  def cash_balance
    user.cash_balance_for(studio).amount
  end

  def badges_per_type_category_level
    BadgePlanAnalytics.new( badge_plan ).badges_per_type_category_level
  end

  def cash_running_balance_per_week
    [
      {
        name: "Balance",
        data: CashAnalytics.new( user: user, studio: studio, date_range: year.start_date..year.end_date ).running_balance_per_week(weeks: weeks_of_the_school_year)
      }
    ]
  end

  def badge_plan
    @_badge_plan ||= user.badge_plan_for studio
  end

  def sessions_remaining_at_current_pace
    BadgePlanAnalytics.new( badge_plan ).sessions_remaining_at_current_pace
  end

  def estimated_badge_plan_completion_date
    BadgePlanAnalytics.new( badge_plan ).estimated_completion_date
  end

  def year
    @_year ||= CalendarManager.new(studio: studio).last_active_year
  end

  def peer_reviews_given
    PeerReview.where(peer_reviewable: studio.badge_assignments, reviewer: user, created_at: year.start_date..year.end_date).size
  end

  def peer_reviews_received
    PeerReview.where(peer_reviewable: badge_assignments, created_at: year.start_date..year.end_date).size
  end

  private

    def challenges
      @_challenges ||= ChallengeFinder.new(studio: studio, user: user, viewer: viewer, due_date: year.start_date..year.end_date ).call
    end

    def challenge_ids
      @_challenge_ids ||= challenges.map(&:id)
    end

    def submissions
      @_submissions ||= user.submissions.where(challenge_id: challenges).includes(:challenge, :peer_approvals)
    end

    def badge_assignments
      @_badge_assignments ||= badge_plan.assignments
    end

    def categories
      @_categories ||= CategoryFinder.new(studio: studio, viewer: viewer, challenges: challenges).call
    end

    def category_points_per_week category
      weeks_of_the_school_year.map do |week|
        challs = ChallengesFilter.new(challenges, user: user).call({ category:, date_range: week.start_date..week.end_date })
        PointCalculator.new(points_type: "earned", challenges: challs, submissions: submissions).call
      end
    end
end
