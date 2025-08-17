class ApplicationController < ActionController::Base
  include ApplicationHelper, Auth0Helper, GlobalsHelper, RolesHelper, SchoolsHelper, PeopleNavigatorHelper, HandleRoleSwitching

  before_bugsnag_notify :add_diagnostics_to_bugsnag, :add_user_info_to_bugsnag

  before_action :authenticate_user!, unless: :in_public_pages?
  before_action :handle_role_context_switching, if: :user_signed_in?
  before_action :set_current_global
  before_action :set_primary_studio, if: :user_signed_in?
  before_action :authenticate_school!, :authenticate_studio!, :authenticate_release!, if: :current_school, unless: :in_school_errors?
  before_action :update_last_seen_at, if: :user_signed_in?
  before_action :check_agreement_signed!

  around_action :set_time_zone, if: :current_school

  rescue_from CanCan::AccessDenied do |exception|
    redirect_to root_path, alert: "You can't access this page"
  end
  
  private
    def set_time_zone(&block)
      Time.use_zone(current_school.time_zone, &block)
    end

    def authenticate_school!
      unless current_user.super_admin? || current_school.in?(current_user.schools)
        redirect_to root_path, alert: "You can't access this page"
      end
    end

    def authenticate_studio!
      unless accessible_studios.present? || current_user.mentor? || current_user.school_admin? || current_user.super_admin? || controller_path == "logout"
        redirect_to school_no_studio_path(current_school)
      end
    end

    def authenticate_release!
      if Rails.env == "edge" && !current_user.super_admin? && !current_school_is_edge?
        reset_session
        redirect_to root_path, alert: "Please use journey.actonacademy.org"
      end
    end

    def authenticate_admin!
      unless current_user.admin_role?
        redirect_to root_path, alert: "You can't access this page"
      end
    end

    def add_diagnostics_to_bugsnag(report)
      report.add_tab(:diagnostics, {
        school: current_school,
        studio: current_studio,
      })
    end

    def add_user_info_to_bugsnag(report)
      report.user = {
        email: current_user.email,
        name: current_user.name,
        id: current_user.id
      }
    end

    def update_last_seen_at
      if current_user.last_seen_at.nil? || (current_user.last_seen_at < 30.minutes.ago)
        current_user.update_attribute(:last_seen_at, Time.now)
      end
    end

    def set_current_global
      Current.user = current_user
      Current.school = current_school
      Current.studio = current_studio
      Current.request_id = request.uuid
      Current.user_agent = request.user_agent
      Current.ip_address = request.ip
    end

    def set_primary_studio
      @primary_studio = current_school&.primary_studio_for(current_user)
    end

    def check_agreement_signed!
      return unless Flipper.enabled?(:access_and_use_agreement, current_school)
      return unless user_signed_in? && current_user.admin_role? && current_user.role != 'super_admin'
      return if current_user.access_and_use_agreement&.signed
 
      redirect_to new_school_admin_user_access_and_use_agreement_path(school_id: current_school.random_id, user_id: current_user.random_id)
    end
  
end
