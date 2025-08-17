class Notifications::SettingsController < ApplicationController
  def show
  end

  def update
    current_user.update(notification_params)
    redirect_to school_studio_notifications_settings_path(current_school, current_studio),
                notice: "Settings updated successfully."
  end

  private
    def notification_params
      params.require(:user).permit(:has_notifications_in_app,
        :has_notifications_via_email,
        :has_notifications_for_comments,
        :has_notifications_for_bulletin_board_posts,
        :has_notifications_for_peer_reviews,
        :has_notifications_for_has_eagle_bucks
      )
    end
end
