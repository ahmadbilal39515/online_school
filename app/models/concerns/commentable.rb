module Commentable
  extend ActiveSupport::Concern

  included do
    has_many :active_comments, -> { active.oldest.includes(:versions) }, as: :commentable, class_name: "Comment"
    has_many :comments, as: :commentable, dependent: :destroy
    has_many :commentators, through: :comments, source: :user
    has_many :notification_subscriptions, -> { includes(:user).subscribed }, as: :subscribable, class_name: "NotificationSubscription"
    has_many :notification_unsubscriptions, -> { includes(:user).unsubscribed }, as: :subscribable, class_name: "NotificationSubscription"

    delegate :first_name, :name, to: :user, prefix: true

    def comments_for_host host
      active_comments.for_host(host)
    end

    def commentators_for_host host
      User.where(id: active_comments.for_host(host).pluck(:user_id))
    end

    def notification_subscribers_for_host host
      User.where(id: notification_subscriptions.for_host(host).pluck(:user_id))
    end

    def notification_unsubscribers_for_host host
      User.where(id: notification_unsubscriptions.for_host(host).pluck(:user_id))
    end

    def additional_notification_recipients
      User.none
    end

    def should_notify_everyone_in_studio
      false
    end

    def notifiable_path *args
      raise NotImplementedError, "#{self.class.name} should have implemented..."
    end
  end
end
