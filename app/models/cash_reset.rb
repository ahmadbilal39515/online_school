class CashReset < ApplicationRecord
  belongs_to :studio
  belongs_to :resetter, class_name: "User"

  after_create :reset_cash_balances_for_studio

  delegate :first_name, :last_name, :name, to: :resetter, prefix: true

  private

    def reset_cash_balances_for_studio
      make_sure_everyone_has_a_balance

      CashReset.transaction do
        CashBalance.active_students_only(studio).map { |balance| reset_balance(balance) }
      end
    end

    def reset_balance balance
      CashTransaction.create!(
        cash_reset_id: id, studio: studio,
        from: resetter, to: balance.user,
        for: reset_reason, occasion: "reset",
        amount: reset_amount(balance)
      )
    end

    def reset_reason
      @_reason ||= CashTransactionReason.find_or_create_by!(studio: studio, occasion: "reset", description: "Reset all balances", status: "published")
    end

    def reset_amount balance
      if max && ( balance.amount >= max )
        return max - balance.amount
      elsif min && ( balance.amount <= min )
        return min - balance.amount
      else
        return 0
      end
    end

    def make_sure_everyone_has_a_balance
      studio.students.map { |u| CashBalance.find_or_create_by!(user: u, studio: studio) }
    end
end
