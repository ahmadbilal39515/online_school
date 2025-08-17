module BugReportsHelper
  def reporter_name(bug_report)
    bug_report.user&.name.presence || bug_report.reporter_name
  end

  def reporter_email(bug_report)
    bug_report.user&.email.presence || bug_report.reporter_email
  end
end
