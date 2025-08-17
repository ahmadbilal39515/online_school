module NotificationsHelper
  def notification_status_humanize status
    return "removed their review of" if status == "not_reviewed_yet"
    (status.presence || "reviewed").humanize.downcase
  end
end
