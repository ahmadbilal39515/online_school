class CashTransactionReason < ApplicationRecord
  include RandomId, Statusable

  belongs_to :studio

  validates :description, presence: true
  validates :occasion, inclusion: { in: CashTransaction::OCCASIONS }

  scope :newest, -> { order created_at: :desc }
  scope :reportable, -> { active.where is_reportable: true }
end
