class Tracking::Tracker::WeekliesController < TrackingController
  def show
    @tracker = TrackerFacade.new(current_user, current_studio, current_user, date: params[:date], show_drafts: true)
  end
end
