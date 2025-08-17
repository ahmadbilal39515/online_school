class BadgeMgmtController < ApplicationController
  before_action :authorize_admin

  private
    def authorize_admin
      unless current_user.admin_role?
        redirect_to root_path, alert: "You can't access this page"
      end
    end
end
