class Comment < ApplicationRecord
  include RandomId, Statusable, Orderable, Versionable, Notifiable

  COMMENTABLE_TYPES_WITHOUT_HOST_REQUIREMENT = ["Message", "Post"]

  belongs_to :user
  belongs_to :commentable, polymorphic: true, touch: true
  belongs_to :host, class_name: "User", optional: true

  validates :user, :commentable, :content, presence: true
  validate :host_requirement, on: :create

  delegate :first_name, :name, :nickname, to: :user, prefix: true
  delegate :first_name, :name, :nickname, to: :host, prefix: true
  delegate :comments_for_host, to: :commentable, prefix: true
  delegate :school, :studio, :additional_notification_recipients,
           :should_notify_everyone_in_studio,
           :notification_subscribers_for_host, :notification_unsubscribers_for_host, to: :commentable

  scope :for_host, -> (host) { where(host: host) }

  def local_notification_recipients
    User.where(id: [host] + commentable.commentators_for_host(host) + additional_notification_recipients + notification_subscribers_for_host(host))
  end

  def skip_notification_for_recipients
    [user, notification_unsubscribers_for_host(host)].flatten.compact
  end

  def summary
    "#{ user.name } commented on #{ commentable.name }"
  end

  alias_method :parent, :commentable

  private

    def host_requirement
      if host_id.nil? && COMMENTABLE_TYPES_WITHOUT_HOST_REQUIREMENT.exclude?(commentable_type)
        errors.add(:host_id, "This commentable type requires a host.")
      end
    end
end
