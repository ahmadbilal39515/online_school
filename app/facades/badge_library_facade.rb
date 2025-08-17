class BadgeLibraryFacade
  attr_reader :user, :studio

  delegate :name, :first_name, to: :user, prefix: true

  def initialize studio, user
    @user = user
    @studio = studio
  end

  def badges
    @_badges ||= studio.badges.includes(:category).published.newest
  end

  def status_for badge
    assignment = assignments.detect { |a| a.badge_id == badge.id } || NoBadgeAssignment.new
    assignment.status
  end

  def date
    nil
  end

  # private

    def assignments
      @_assignments ||= BadgeAssignment.where(badge_plan: user.badge_plans, badge: badges)
    end
end
