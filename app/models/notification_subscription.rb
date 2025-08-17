class NotificationSubscription < ApplicationRecord
  belongs_to :user
  belongs_to :subscribable, polymorphic: true
  belongs_to :host, class_name: "User", optional: true

  delegate :random_id, to: :host, prefix: true

  scope :subscribed, -> { where is_subscribed: true }
  scope :unsubscribed, -> { where is_subscribed: false }
  scope :for_host, -> (host) { where(host: host) }

  def self.find_or_update user:, subscribable:, host:, is_subscribed:
    subscription = NotificationSubscription.find_by(user: user, subscribable: subscribable, host: host)

    if subscription
      subscription.update(is_subscribed: is_subscribed)
    else
      subscription = NotificationSubscription.create!(user: user, subscribable: subscribable, host: host, is_subscribed: is_subscribed)
    end
    return subscription
  end
end
