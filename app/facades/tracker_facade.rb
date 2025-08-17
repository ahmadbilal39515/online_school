class TrackerFacade
  attr_reader :user, :studio, :date_context, :viewer

  delegate :first_name, :name, :id, :can_edit_history, to: :user, prefix: true

  def initialize user, studio, viewer, **options
    @user = user
    @studio = studio
    @viewer = viewer
    @date_params = options[:date]
    @date_context = options[:date_context] || "weekly"
    @show_drafts = options[:show_drafts] || false
  end

  def active?
    challenges.present? || smart_goal_rows.present?
  end

  def locked?
    return false if user.can_edit_history
    Time.zone.now > date.in_time_zone.end_of_week.end_of_day
  end

  def current_or_future_week?
    Time.zone.now < date.in_time_zone.end_of_week.end_of_day
  end

  def challenges
    @_challenges ||= ChallengeFinder.new(
      studio: studio,
      user: user,
      viewer: viewer,
      due_date: date_range,
      statuses_to_show: challenge_statuses_to_show,
      sort: date_context
    ).call.to_a
  end

  def challenges_for(options = {})
    ChallengesFilter.new(challenges, user: user).call(options)
  end

  def points_for points_type:, **challenge_filters
    PointCalculator.new(points_type: points_type, challenges: challenges_for(challenge_filters), submissions: submissions, challenges_excluded_from_target_points: challenges_for(badge: unenrolled_badges)).call
  end

  def categories
    @_categories ||= CategoryFinder.new(studio: studio, viewer: viewer, challenges: challenges, smart_methods: smart_methods_in_use).call
  end

  def categories_with_non_smart_method_challenges
    studio.active_categories.where(id: challenges.select { |c| c.type != "SmartGoal" }.map(&:category).uniq).alphabetically
  end

  def categories_without_challenges
    studio.active_categories.alphabetically - categories_with_non_smart_method_challenges
  end

  def badges category: nil, enrolled: nil
    challenges_badges_for_category = challenge_badges(category: category)
    return ( challenges_badges_for_category & unenrolled_badges ) if enrolled == false
    return challenges_badges_for_category & enrolled_badges if enrolled == true
    return challenges_badges_for_category
  end

  def enrolled_in_badge? badge
    badge.in?(enrolled_badges)
  end

  def smart_goal_rows
    @_smart_goal_rows ||= SmartGoalRow.where(user: user, date: date.beginning_of_week, smart_method: studio.smart_methods).includes(:smart_method, :user).order(created_at: :desc)
  end

  def smart_methods_from_challenges
    @_active_smart_methods ||= challenges_for(type: "SmartGoal").map(&:smart_method).sort_by(&:name).uniq - smart_goal_rows.map(&:smart_method)
  end

  def smart_methods_in_use
    @_smart_methods_in_use ||= ( smart_goal_rows.map(&:smart_method) + challenges_for(type: "SmartGoal").map(&:smart_method) ).uniq
  end

  def smart_goal_challenge_for smart_method:, day:, **options
    challenges_for(type: "SmartGoal", smart_method: smart_method, day: day, return_challengeables: options[:return_challengeables]).first.presence || NoSmartGoal.new(smart_method: smart_method, due_date: day.end_of_day)
  end

  def find_tracker_note category:, parent:
    tracker_notes.detect { |n| n.category == category && n.parent == parent } || TrackerNote.new(category: category, parent: parent, user: user, date: date)
  end

  def new_tracker_note
    TrackerNote.new(user: user, date: date)
  end

  def submission_for challenge
    submissions.detect { |s| s.challenge_id == challenge.id } || NoSubmission.new(challenge, user)
  end

  def date
    date_from_params
  end

  def weekdays
    @_days ||= begin
      week_days = (date_from_params.beginning_of_week..date_from_params.end_of_week).select do |d|
        d.strftime("%A").in?(studio.weekly_tracker_days_of_the_week)
      end

      challenge_dates = challenges.each_with_object(Set.new) do |challenge, dates|
        due_date = challenge.due_date_for(user)&.to_date
        dates << due_date if due_date
      end

      (week_days + challenge_dates.to_a).uniq.sort.presence || [date_from_params]
    end
  end

  def weekly_calendar
    studio.calendars.find_by(start_date: date_range)
  end

  def comments_for_challenge challenge
    all_comments.select { |comment| comment.commentable == challenge }
  end

  def new_one_off_task
    OneOffTask.new
  end

  def new_smart_goal
    SmartGoal.new
  end

  def new_badge_task
    BadgeTask.new
  end

  def new_reflection_question
    ReflectionQuestion.new
  end

  def challenges_next_up
    @_challenges_next_up ||= NextUpChallengesFinder.new(badge_plan).call
  end

  def badge_plan
    @_badge_plan ||= ( user.badge_plan_for(studio) || NoBadgePlan.new )
  end

  def timestamp
    date.beginning_of_week.to_time.to_i
  end

  def user_cache_key
    [studio, timestamp, user, badge_plan]
  end

  def smart_goals_cache
    [smart_methods_in_use.max_by(&:updated_at), challenges_for(type: "SmartGoal").max_by(&:updated_at), smart_goal_rows.max_by(&:updated_at)]
  end

  def challenge_table_cache_key
    [studio, timestamp, badge_plan, most_recent_non_smart_goal_submission, tracker_notes.max_by(&:updated_at)]
  end

  def unique_challenges_for_day(type:, day:, **options)
    challenges_for(type: type, day: day, **options).uniq
  end

  private

    def submissions
      @_submissions ||= begin
        user.submissions
          .where(challenge_id: challenges.map(&:id))
          .includes(:peer_approvals, peer_reviews: :reviewer, challenge: :challengeable)
          .to_a
      end
    end

    def date_from_params
      Time.zone.parse(@date_params.presence || Time.current.to_s).to_date
    end

    def date_range
      date.beginning_of_week.in_time_zone..date.in_time_zone.end_of_week.end_of_day
    end

    def challenge_statuses_to_show
      @show_drafts ?  ["published", "draft"] : ["published"]
    end

    def all_comments
      @_all_comments ||= Comment.where(commentable: challenges, host: user).active
    end

    def challenge_badges category: nil
      challenges_for(type: "BadgeTask", category: category).map(&:badge).uniq.sort_by { |b| b.updated_at }
    end

    def enrolled_badges
      @_enrolled_badges ||= badge_plan.badges
    end

    def unenrolled_badges
      @_unenrolled_badges ||= challenge_badges - enrolled_badges
    end

    def tracker_notes
      @_tracker_notes ||= begin
        TrackerNote
          .where(user: user, date: date_range)
          .includes(:category, :parent)
          .to_a
      end
    end

    def most_recent_non_smart_goal_submission
      submissions.select { |s| s.challenge_id.in?(challenges_for(except_type: "SmartGoal").map(&:id)) }.max_by(&:updated_at)
    end
end
