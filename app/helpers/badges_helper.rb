module BadgesHelper
  def is_milestone_expanded? badge_facade, milestone
    is_in_progress?(@badge_facade.progress.for_milestone(milestone)) ||
    milestone.active_badge_tasks.detect { |b| b.required && badge_facade.submission_status_for(b) == "overdue" }
  end

  def are_requirements_expanded? badge_facade
    badge_facade.badge_assignment_in_progress? && badge_facade.progress.percentage == 100
  end
  
  def are_approvals_expanded? badge_facade
    badge_facade.badge_assignment_in_review?
  end

  def school_is_network_school?(school_id)
    school_id == Rails.application.credentials.dig(Rails.env.to_sym, :network_school).to_s
  end

  def show_network_toggle?
    current_user.has_global_network? && !school_is_network_school?(params[:school_id])
  end

  def active_view_class(view_name)
    "active" if params[:view] == view_name || (view_name == 'school' && params[:view].blank?)
  end

  def badge_status_tag(badge, view:)
    status = badge.status.humanize
    content_tag(:span, status)
  end

  def global_view_param
    params[:view] == 'global_network' ? { view: 'global_network' } : {}
  end

  def disable_for_global_view?(user)
    params[:view] == 'global_network' && !user.super_admin?
  end

  def disable_for_non_admin?(user)
    !user.super_admin? && !user.guide? && !user.school_admin?
  end

  def badge_row_disabled?(user)
    params[:view] == 'global_network' && !user.super_admin?
  end

  def effective_school
    if params[:view] == 'global_network'
      Rails.application.credentials.dig(Rails.env.to_sym, :network_school).to_s
    else
      current_school
    end
  end
  
  def effective_studio
    if params[:view] == 'global_network'
      Rails.application.credentials.dig(Rails.env.to_sym, :network_studios).first[1]
    else
      current_studio
    end
  end

  def show_last_copied_column?
    params[:view] == 'global_network' || school_is_network_school?(params[:school_id])
  end

  def accessible_studios_with_network
    return [] unless current_user
  
    studios = accessible_studios.to_a
  
    if current_user.super_admin?
      network_studio_ids = Rails.application.credentials.dig(Rails.env.to_sym, :network_studios)&.values
      if network_studio_ids.present?
        network_studios = Studio.where(random_id: network_studio_ids).active
        studios += network_studios
      end
    end
  
    studios.uniq.sort_by(&:name)
  end

  def all_active_schools_with_studios
    School.includes(:studios).where(studios: { archived_at: nil }).order(:name)
  end
end
