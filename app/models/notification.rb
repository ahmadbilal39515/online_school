class Notification < ApplicationRecord
  after_create :send_email, if: :recipient_receives_emails?

  belongs_to :notifiable, polymorphic: true
  belongs_to :recipient, class_name: "User"
  belongs_to :triggerer, class_name: "User"

  validate :recipient_is_not_triggerer

  delegate :first_name, :name, :email, to: :recipient, prefix: true
  delegate :first_name, :name, :email, to: :triggerer, prefix: true
  delegate :notifiable_path, :summary, :school, :studio, to: :notifiable
  delegate :parent, to: :notifiable, prefix: true
  delegate :name, :title, :occasion, :host, :host_first_name,
           :for_description, :created_at, :updated_at,
           :status, :amount, :appealee, :appealee_first_name,
           :user, :user_first_name, :badge_name,
           :skip_notify_myself_validation,
            to: :notifiable, prefix: true, allow_nil: true
  delegate :name, :title, :challenge_name, :badge_name,
            to: :notifiable_parent, prefix: true, allow_nil: true
  delegate :name, to: :school, prefix: true

  scope :newest, -> { order(created_at: :desc) }
  scope :unread, -> { where(read_at: nil).newest }
  scope :unclicked, -> { where(clicked_at: nil).newest }

  def partial_path
    path = "layouts/#{ notifiable_type.underscore }"
    path += "_#{ custom_occasion }" if custom_occasion.present?
    path += "_#{ notifiable_parent.class.name.underscore }" if notifiable_parent
    return path
  end

  private

    def recipient_is_not_triggerer
      if !notifiable_skip_notify_myself_validation && triggerer && recipient.id == triggerer.id
        errors.add(:recipient, "is receiving a notification from themselves")
      end
    end

    def send_email
      NotificationsMailer.new_notification(self).deliver_now
      update_attribute :emailed_at, Time.current
    end

    def recipient_receives_emails?
      false
    end
end
