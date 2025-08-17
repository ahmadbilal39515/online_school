module Notifiable
  extend ActiveSupport::Concern

  included do
    attr_accessor :skip_notifications_on_create

    after_create :add_notifications
    has_many :notifications, as: :notifiable, dependent: :destroy
  end

  def add_notifications
    return false if skip_notifications_on_create
    notification_recipients.each do |recipient|
      Notification.create({ recipient: recipient, triggerer: notification_triggerer, notifiable: self }.merge(local_notification_attributes))
    end
  end

  def notification_recipients
    User.where(id: default_notification_recipients.map(&:id) + local_notification_recipients.map(&:id) - skip_notification_for_recipients.map(&:id)).can_receive_notifications
  end

  def notifiable_path
    parent.notifiable_path(host: host)
  end

  def default_notification_recipients
    return studio.everyone if should_notify_everyone_in_studio
    User.none
  end

  def local_notification_recipients
    User.none
  end

  def local_notification_attributes
    {}
  end

  def summary
    "You have a new notification from Journey Tracker"
  end

  def parent
    nil
  end

  def notification_triggerer
    self.user
  end

  def skip_notifications_on_create
    false
  end

  def skip_notification_for_recipients
    User.none
  end

  def should_notify_everyone_in_studio
    false
  end

  def skip_notify_myself_validation
    false
  end
end
