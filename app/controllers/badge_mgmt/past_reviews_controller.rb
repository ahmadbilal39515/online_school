class BadgeMgmt::PastReviewsController < BadgeMgmtController
  def index
    @badge_assignments = current_studio.badge_assignments.where(status_changed_at: date_range).order(status_changed_at: :asc).includes(:user, :badge, :peer_reviews)
  end

  private

    def date_range
      start_date = parse_date(params[:start_date]).try(:beginning_of_day) || Date.current.beginning_of_week
      end_date = parse_date(end_date).try(params[:end_date]) || Date.current.end_of_week
      return start_date..end_date
    end

    def parse_date param
      Time.zone.parse(param).to_date if param.present?
    end
end
