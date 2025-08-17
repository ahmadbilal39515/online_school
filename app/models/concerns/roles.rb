module Roles
  extend ActiveSupport::Concern

  included do
    ROLES = ["student", "guide", "mentor", "school_admin", "super_admin"]
    ADMIN_ROLES = ["school_admin", "guide", "super_admin"]

    validates :role, inclusion: {
      in: ROLES,
      message: "%{value} is not a valid role"
    }

    scope :super_admins, -> { where(role: "super_admin") }
    scope :students, -> { where(role: "student") }
    scope :can_receive_notifications, -> { where(role: ROLES - ["mentor"]) }
  end

  def current_role
    role
  end

  def student?
    current_role == "student"
  end

  def guide?
    current_role == "guide"
  end

  def mentor?
    current_role == "mentor"
  end

  def school_admin?
    current_role == "school_admin"
  end

  def super_admin?
    role == "super_admin"
  end

  def admin_role?
    ADMIN_ROLES.include?(current_role)
  end
end

