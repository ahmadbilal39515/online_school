class BadgePlanAnalytics
  attr_accessor :badge_plan

  def initialize badge_plan
    @badge_plan = badge_plan
  end

  def running_count badge_assignment_type
    array, total = [], 0
    badge_plan.sessions.each do |session|
      total = calculate_running_count_for_session(total, session, badge_assignment_type)
      array << total
    end
    return array
  end

  def badges_per_type_category_level
    array = []
    BadgeAssignment::STATUSES_ORDERED.reverse.each_with_index do |status, stat_index|
      badge_plan.categories.each_with_index do |category, cat_index|
        ob = {
          name: status.humanize,
          stack: category.name,
          data: badges_per_level(category: category, status: status).map(&:size),
          badge_names: badges_per_level(category: category, status: status).map { |a| a.map { |b| b.badge_name if b }.compact.sort.join(", ") },
          color: ColorForStatus.new(status).call
        }
        ob = ob.merge({ linkedTo: ":previous" }) if cat_index != 0
        array << ob
      end
    end
    return array
  end

  def sessions_remaining_at_current_pace
    return false unless ( current_pace && current_pace > 0 )
    (assignments.remaining.size / current_pace).ceil
  end

  def current_pace
    pace_sessions = last_sessions(3)
    return false if pace_sessions.size < 1
    assignments.where(session: pace_sessions).approved.size / pace_sessions.size.to_f
  end

  def last_sessions no_of_sessions
    badge_plan.sessions.already_ended.last(no_of_sessions)
  end

  def estimated_completion_date
    return false unless sessions_remaining_at_current_pace
    current_session_index = badge_plan.studio_sessions.index(last_active_session)
    completion_session = badge_plan.studio_sessions[current_session_index + sessions_remaining_at_current_pace].presence || NoSession.new
    completion_session.end_date
  end

  private

    def sessions_up_to_today
      @_sessions_up_to_today ||= badge_plan.sessions.select { |s| s.start_date <= Date.current }
    end

    def calculate_running_count_for_session total, session, badge_assignment_type
      if badge_assignment_type == "earned" && !session.in?(sessions_up_to_today)
        nil
      else
        total += assignment_count_for_session(badge_assignment_type, session)
      end
    end

    def assignment_count_for_session badge_assignment_type, session
      return badge_plan.assignments.where(session: session).scheduled.size if badge_assignment_type == "scheduled"
      return badge_plan.assignments.where(session: session).earned.size if badge_assignment_type == "earned"
      raise IncorrectLookUp
    end

    def badges_per_level category:, status:
      badge_plan.levels.by_position.map { |level| assignments.select { |a| a.plan_template_level == level && a.status == status && a.category == category } }
    end

    def assignments
      @_assignments ||= badge_plan.assignments.includes(:session, :plan_template_level, :category, badge: :category)
    end

    def last_active_session
      CalendarManager.new(studio: badge_plan.studio).last_active_session
    end
end
