class CashAppeal < ApplicationRecord
  include Notifiable

  belongs_to :cash_transaction
  belongs_to :user
  belongs_to :reviewer, class_name: "User", optional: true
  has_one :appealee, through: :cash_transaction, source: :from
  has_one :studio, through: :cash_transaction
  has_one :school, through: :cash_transaction

  validates :status, inclusion: { in: ["in_review", "approved", "denied"] }
  validates :cash_transaction_id, uniqueness: {
    message: "This transaction is already being appealed" }

  delegate :undo, :undone_at, :from, to: :cash_transaction, prefix: true
  delegate :first_name, to: :user, prefix: true
  delegate :first_name, to: :appealee, prefix: true
  delegate :first_name, to: :reviewer, prefix: true

  scope :in_review, -> { joins(:cash_transaction).where(status: "in_review").merge(CashTransaction.active) }
  scope :approved, -> { where(status: "approved") }
  scope :denied, -> { where(status: "denied") }

  def in_review?
    status == "in_review"
  end

  def approved?
    status == "approved"
  end

  def denied?
    status == "denied"
  end

  def reviewed?
    status != "in_review"
  end

  def undone_before_appeal?
    in_review? && cash_transaction_undone_at.present?
  end

  def update_appeal_status appeal_params, current_user
    CashAppeal.transaction do
      update!(appeal_params)
      create_appeal_review_notifications
      cash_transaction_undo(current_user) if approved?
    end
  end

  def local_notification_recipients
    [appealee] + studio.council_members
  end

  def notifiable_path
    in_review? ? [school, studio, :cash, :appeals] : [school, studio, :cash, Current.user]
  end

  private

    def create_appeal_review_notifications
      recipients = [user, appealee] - [Current.user]
      recipients.each do |u|
        Notification.create(recipient: u, triggerer: reviewer, notifiable: self, custom_occasion: "review", properties: { review_status: status })
      end
    end
end
