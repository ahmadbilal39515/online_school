class Notifications::SubscriptionsController < ApplicationController
  def create
    @subscription = NotificationSubscription.find_or_update(subscribable: subscribable, user: current_user, host: host, is_subscribed: true)
  end

  def destroy
    @subscription = NotificationSubscription.find_or_update(subscribable: subscribable, user: current_user, host: host, is_subscribed: false)
  end

  private

    def subscription_params
      params.require(:notification_subscription).permit(:subscribable_type, :subscribable_id, :host)
    end

    def subscribable
      @_subscribable ||= subscription_params[:subscribable_type].constantize.find_by(id: subscription_params[:subscribable_id])
    end

    def host
      @_host ||= User.find_by(random_id: subscription_params[:host])
    end
end
