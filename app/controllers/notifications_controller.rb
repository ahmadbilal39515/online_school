class NotificationsController < ApplicationController
  def me
  end

  def index
    respond_to do |format|
      format.js {
        current_user.notifications.unread.update_all(read_at: Time.now) if current_user.notifications.unread.present?
        @notifications = current_user.notifications.newest.paginate( page: params[:page], per_page: 10 )
      }
    end
  end

  def update
    if params[:mark_all_as_read] == "true"
      current_user.notifications.unclicked.update_all clicked_at: Time.now
    else
      current_user.notifications.find(params[:id]).update(clicked_at: Time.now)
      head :ok
    end
  end
end
