class BugReportsController < ApplicationController
  skip_before_action :authenticate_user!

  def create
    @bug_report = BugReport.new(bug_report_params)

    @bug_report.user = current_user if user_signed_in?

    if @bug_report.save
      BugReportMailer.bug_report_email(@bug_report).deliver_later
      redirect_back fallback_location: root_path, notice: "Thank you for reporting the issue!"
    else
      redirect_back fallback_location: root_path, alert: "Something went wrong."
    end
  end

  private

  def bug_report_params
    params.require(:bug_report).permit(:bug_type, :description, :url, :screenshot, :reporter_name, :reporter_email)
  end
end
