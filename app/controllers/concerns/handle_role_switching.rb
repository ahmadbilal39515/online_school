# frozen_string_literal: true

# Handles automatic role switching when users navigate between different schools
#
module HandleRoleSwitching
  extend ActiveSupport::Concern

  private

  def handle_role_context_switching
    return unless selected_school_id.present?

    user_enrollments = @_cached_user_enrollments ||= current_user.school_enrollments.includes(:school)
    return promote_to_super_admin if has_super_admin_enrollment?(user_enrollments)

    school_enrollment = user_enrollments.find { |enrollment| enrollment.school&.random_id == selected_school_id }
    new_role = determine_role_for_context(selected_school_id, school_enrollment)

    return if new_role == current_user.role

    current_user.update!(role: new_role)
  end

  def has_super_admin_enrollment?(user_enrollments)
    user_enrollments.any? { |enrollment| enrollment.role == "super_admin" }
  end

  def promote_to_super_admin
    current_user.update!(role: "super_admin")
  end

  def determine_role_for_context(school_id, school_enrollment)
    if network_school?(school_id)
      school_enrollment&.role.in?(%w[guide school_admin]) ? current_user.role : "student"
    elsif can_promote_student_role?(school_enrollment)
      school_enrollment.role
    else
      current_user.role
    end
  end

  def can_promote_student_role?(school_enrollment)
    current_user.role == "student" &&
      school_enrollment&.role.present? &&
      school_enrollment.role != "student"
  end

  def selected_school_id
    params[:school_id] || params[:id]
  end

  def network_school?(school_id)
    school_id.in?([affiliate_network_school_id, guide_network_school_id])
  end

  def affiliate_network_school_id
    Rails.application.credentials.dig(Rails.env.to_sym, :affiliate_network_school).to_s
  end

  def guide_network_school_id
    Rails.application.credentials.dig(Rails.env.to_sym, :guide_network_school).to_s
  end
end
