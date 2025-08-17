module RolesHelper
  def available_role_assignments assigner, attendee_singular: nil
    if assigner.guide?
      [["#{ attendee_singular.presence || 'Eagle' }", "student"]]
    elsif assigner.school_admin?
      [["#{ attendee_singular.presence || 'Eagle' }", "student"], ["Guide", "guide"], ["School Admin/Owner", "school_admin"]]
    elsif assigner.super_admin?
      [["#{ attendee_singular.presence || 'Eagle' }", "student"], ["Guide", "guide"], ["School Admin/Owner", "school_admin"], ["Super Admin", "super_admin"]]
    end
  end

  def schoolized_role(role)
    return current_school.attendee_singular if role == "student"
    role&.humanize || "Unknown"
  end
end
