class NextUpChallengesFinder
  attr_accessor :badge_plan

  delegate :id, :updated_at, to: :badge_plan, prefix: true

  def initialize badge_plan
    @badge_plan = badge_plan
  end

  def call
    Rails.cache.fetch("/next-up-challenge-finder/#{badge_plan_id}-#{badge_plan_updated_at}") do
      badge_assignments.map { |a| find_next_up_challenge_for_badge(a.badge) }.compact
    end
  end

  private

    def badge_assignments
      @_badge_assignments ||= badge_plan.assignments.where(badge_id: unearned_badge_ids).preload(badge: [ active_challenges: [:custom_due_dates, :submissions, challengeable: :milestone] ]).ordered
    end

    def unearned_badge_ids
      @_unearned_badge_ids ||= categories.map { |category| badge_plan.assignments_for_category(category, simple: true).detect { |a| !a.earned? && a.badge_id.present? } }.compact.map(&:badge_id)
    end

    def categories
      @_categories ||= badge_plan.categories
    end

    def user
      @_user ||= badge_plan.user
    end

    def find_next_up_challenge_for_badge badge
      badge.active_challenges.sort_by { |c| [c.milestone_position.to_i, c.position.to_i] }.detect { |c| c.required && c.student_scheduled? && c.due_date_for(user).nil? && c.submission_by(user).new_record? }
    end
end
