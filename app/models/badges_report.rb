class BadgesReport
  attr_reader :start_date, :end_date, :studio

  def initialize studio, start_date=nil, end_date=nil
    @studio = studio
    @start_date = parse_date(start_date).try(:beginning_of_day) || CalendarManager.new(studio: studio).last_active_session.start_date || Date.current.beginning_of_week
    @end_date = parse_date(end_date).try(:end_of_day) || CalendarManager.new(studio: studio).last_active_session.end_date ||Date.current.end_of_week
  end

  def active?
    badge_reviews.present?
  end

  def students
    @studio.students.alphabetically
  end

  def badge_reviews_asked_per_student
    students.map { |s| -(badge_reviews.select { |b| b[:reviewee] == s }.size) }
  end

  def badge_reviews_given_per_student
    students.map { |s| badge_reviews.select { |b| b[:reviewer] == s }.size }
  end

  def badge_reviews
    @_badge_reviews ||= PeerReview.where(created_at: start_date..end_date, peer_reviewable: studio.badge_assignments).includes(:reviewer, peer_reviewable: :user).map { |b| { reviewee: b.reviewee, reviewer: b.reviewer } }
  end

  def badges_earned_per_student
    stu = students.includes(badge_plans: :assignments)
    [
      { name: "Earned", data: stu.map { |s| s.badge_plan_for(studio) && s.badge_plan_for(studio).assignments.approved.size } },
      { name: "Transfer", data: stu.map { |s| s.badge_plan_for(studio) && s.badge_plan_for(studio).assignments.transfer.size } }
    ]
  end

  private

    def parse_date param
      Time.zone.parse(param).to_date if param.present?
    end
end
