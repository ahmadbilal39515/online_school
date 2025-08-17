class BadgeMgmt::Reports::BadgeApproversController < ApplicationController
  def show
    @report = BadgesReport.new(current_studio, params[:start_date], params[:end_date])
  end
end
