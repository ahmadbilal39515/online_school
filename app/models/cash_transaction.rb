class CashTransaction < ApplicationRecord
  include Notifiable

  attr_accessor :to_ids

  OCCASIONS = ["ask", "give", "reset"]

  after_create :update_cash_balance

  belongs_to :studio
  belongs_to :to, class_name: "User"
  belongs_to :from, class_name: "User"
  belongs_to :for, class_name: "CashTransactionReason"
  belongs_to :cash_reset, optional: true
  belongs_to :undoer, class_name: "User", optional: true
  has_one :appeal, class_name: "CashAppeal", dependent: :destroy
  has_one :school, through: :studio

  validates :occasion, inclusion: { in: OCCASIONS }
  validates :to_id, :from_id, :for_id, presence: true
  validate :cant_give_to_themselves

  delegate :name, :first_name, :last_name, to: :to, prefix: true
  delegate :name, :first_name, :last_name, to: :from, prefix: true
  delegate :name, :description, to: :for, prefix: true
  delegate :name, :first_name, :last_name, to: :undoer, prefix: true
  delegate :min, :max, to: :cash_reset, prefix: true
  delegate :resetter, to: :cash_reset
  delegate :first_name, to: :resetter, prefix: true

  scope :active, -> { where(undone_at: nil) }
  scope :newest, -> { order created_at: :desc }

  def available_reasons
    if from.admin_role? || from.is_council_member_of_studio(studio)
      CashTransactionReason.where(studio: studio, occasion: occasion).active
    else
      CashTransactionReason.where(studio: studio, occasion: occasion, is_council_only: false).active
    end
  end

  def active?
    undone_at.nil?
  end

  def undone?
    undone_at.present?
  end

  def undo undoer=nil
    return false if undone_at
    update(undone_at: Time.now, undoer: undoer)
    undo_update_cash_balance
  end

  def locked?
    Time.zone.now > created_at.end_of_day
  end

  def status
    return "undone" if undone_at
    return "completed"
  end

  def status_with_appeal
    return "Undone before appeal" if appeal && appeal.undone_before_appeal?
    return "Appeal #{appeal.status}" if appeal
    status
  end

  def calculate_new_balance balance:
    if occasion.in?(["give", "reset"])
      balance = balance + amount
    elsif occasion == "ask"
      balance = balance - amount
    end
    return balance
  end

  def local_notification_recipients
    [to]
  end

  def notifiable_path
    [school, studio, :cash, Current.user]
  end

  def notification_triggerer
    from
  end

  private

    def update_cash_balance
      balance = CashBalance.find_or_create_by!(user: to, studio: studio)
      balance.update_attribute(:amount, calculate_new_balance(balance: balance.amount) )
    end

    def undo_update_cash_balance
      balance = CashBalance.find_or_create_by!(user: to, studio: studio)

      if occasion.in?(["give", "reset"])
        balance.update_attribute(:amount, balance.amount - amount)
      elsif occasion == "ask"
        balance.update_attribute(:amount, balance.amount + amount)
      end
    end

    def cant_give_to_themselves
      if to == from && occasion.in?(["give", "ask"])
        errors.add(:to, "Can't give to oneself.")
      end
    end
end
