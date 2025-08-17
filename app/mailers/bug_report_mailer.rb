class BugReportMailer < ApplicationMailer
  helper :bug_reports

  def bug_report_email(bug_report)
    @bug_report = bug_report
    emails = ENV['BUG_REPORT_EMAILS'].split(',').map(&:strip)

    return if emails.empty?

    mail(
      to: emails,
      subject: "[Bug Report] #{bug_report.bug_type.titleize} Submitted"
    )
  end
end
