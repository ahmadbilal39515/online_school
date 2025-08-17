class Message < ApplicationRecord
  include RandomId, Commentable, Orderable

  after_create :send_notification, if: :recipient_id

  belongs_to :studio
  belongs_to :sender, class_name: "User"
  belongs_to :recipient, class_name: "User", optional: true
  belongs_to :trigger, polymorphic: true, optional: true

  has_one :school, through: :studio

  delegate :name, :first_name, :last_name, :email, to: :sender, prefix: true
  delegate :name, :first_name, :last_name, :email, to: :recipient, prefix: true
  delegate :challenge, to: :trigger, allow_nil: true
  delegate :challengeable, to: :challenge, allow_nil: true
  delegate :mentor_notes, to: :challenge, allow_nil: true
  delegate :name, to: :challenge, prefix: true, allow_nil: true
  delegate :message_title, to: :challengeable, prefix: true, allow_nil: true
  delegate :name, to: :school, prefix: true

  def title
    super.presence || challengeable_message_title.presence || challenge_name.presence || "Message"
  end

  def notifiable_path *args
    [school, studio, :mentors, self]
  end

  def additional_notification_recipients
    [sender]
  end

  alias_method :name, :title

  private

    def send_notification
      NotificationsMailer.new_message(self).deliver_now
    end
end
