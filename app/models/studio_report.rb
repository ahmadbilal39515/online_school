class StudioReport
  attr_accessor :studio, :start_date, :end_date, :smart_method, :user

  delegate :name, :unit_of_measure_plural, :unit_of_measure, to: :smart_method, allow_nil: true, prefix: true
  delegate :name, to: :user, allow_nil: true, prefix: true

  def initialize studio:, start_date: nil, end_date: nil, viewer: nil, **options
    @studio = studio
    @start_date = parse_date(start_date).try(:beginning_of_day) || CalendarManager.new(studio: studio).last_active_session.start_date || Date.current.beginning_of_week
    @end_date = parse_date(end_date).try(:end_of_day) || CalendarManager.new(studio: studio).last_active_session.end_date || Date.current.end_of_week
    @viewer = viewer
    @smart_method = options[:smart_method].presence || studio.active_smart_methods.alphabetically.first
    @user = options[:user] || studio.students.alphabetically.first
  end

  def active?
    challenges.present?
  end

  def students
    @_students ||= studio.students.alphabetically
  end

  def points_per_category
    categories.map { |c| { name: c.name, data: category_points_per_student(c) } }
  end

  def smart_goal_per_eagle
    students.map do |student|
      goals = ChallengesFilter.new(challenges, user: student).call({ type: "SmartGoal", smart_method: smart_method, creator: student, return_challengeables: true })
      total = 0
      goals.map { |g| total += g.value_achieved.presence || 0 }
      { y: goals.map(&:value_achieved).compact.inject(:+),
        goal_units: goals.map(&:end_at_value).compact.inject(:+),
        goal_points: goals.map(&:points_target).compact.inject(:+),
        earned_points: goals.map(&:points_earned).compact.inject(:+),
        target: goals.map(&:end_at_value).compact.inject(:+)
      }
    end
  end

  def personal_smart_goal_progress
    s_goals = ChallengesFilter.new(challenges, user: user).call({ type: "SmartGoal", creator: user, smart_method: smart_method, return_challengeables: true })
    subs = user.submissions.where(challenge_id: s_goals.map(&:challenge_id))
    date_range.map do |date|
      if smart_goal = s_goals.detect { |s| date == s.due_date.to_date }
        submission = subs.detect { |s| s.challenge_id == smart_goal.challenge_id } || NoSubmission.new
        {
          low: smart_goal.start_at_value.presence || 0,
          high: submission.value_achieved.presence || smart_goal.start_at_value.presence || 0,
          name: submission.additional_answer,
          color: ( (submission.value_achieved.presence || 0) > (smart_goal.start_at_value.presence || 0) ) ? "#27ae60" : "#e74c3c",
          goal: smart_goal.end_at_value.presence || 0,
          change: (submission.value_achieved.presence || smart_goal.start_at_value.presence || 0) - (smart_goal.start_at_value.presence || 0),
          question: smart_method.additional_question,
          answer: submission.additional_answer
        }
      else
        [nil, nil]
      end
    end
  end

  def personal_points_per_category
    categories.map { |c| { name: c.name, data: personal_category_points_per_week(c) } }
  end

  def date_range
    start_date.to_date..end_date.to_date
  end

  def week_range
    WeekFactory.new(start_date: start_date, end_date: end_date, session: self).get_weeks
  end

  private

    def challenges
      @_challenges ||= studio.challenges.where(due_date: due_date, status: "published").includes(challengeable: :category)
    end

    def categories
      @_categories ||= CategoryFinder.new(studio: studio, challenges: challenges + custom_due_dates.map(&:challenge)).call
    end

    def category_points_per_student category
      students.map do |student|
        chall_ids = challenge_ids_for_user(user: student, category: category)
        subs = Submission.where(challenge: chall_ids, user: student).includes(:challenge, :peer_approvals)
        PointCalculator.new(points_type: "earned", submissions: subs).call
      end
    end

    def personal_category_points_per_week category
      week_range.map do |week|
        challs = ChallengesFilter.new(challenges, user: user).call({ category:, date_range: week.start_date..week.end_date })
        subs = Submission.where(challenge: challs, user: user).includes(:challenge, :peer_approvals)
        PointCalculator.new(points_type: "earned", submissions: subs).call
      end
    end

    def challenge_ids_for_user user:, category:
      common_studio_challenges = challenge_ids_with_category_ids.select { |c| c[:category_id] == category.id }.map { |c| c[:challenge_id] }
      custom_due_date_challenge_ids = custom_due_dates.select { |c| c.user_id == user.id && c.category == category && c.due_date.between?(due_date.first, due_date.last) }.map(&:challenge_id)
      [common_studio_challenges + custom_due_date_challenge_ids]
    end

    def challenge_ids_with_category_ids
      @_challenge_ids_with_cat_ids ||= challenges.map { |c| { challenge_id: c.id, category_id: c.category.id } }
    end

    def custom_due_dates
      @_custom_due_dates ||= CustomDueDate.where(user: students, due_date: due_date).includes(challenge: [challengeable: :category])
    end

    def due_date
      start_date..end_date
    end

    def parse_date param
      Time.zone.parse(param).to_date if param.present?
    end
end
