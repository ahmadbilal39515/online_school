class CashAnalytics
  attr_accessor :user, :studio, :date_range

  def initialize user:, studio:, date_range:
    @user = user
    @studio = studio
    @date_range = date_range
  end

  def weekly_asked_of of:, weeks:
    total = weeks.map { |w| CashCalculator.new.total_for(transactions.select { |t| t.occasion == "ask" && t.send(get_transaction_side(of)) == user_id && t.created_at.between?(w.start_date, w.end_date) }) }
    total = total.map { |t| -t } if of == "them"
    return total
  end

  def running_balance_per_week weeks:
    balance_calculator = CashBalanceCalculator.new(studio: studio, user: user)
    weeks.map { |w| balance_calculator.at_date(w.end_date) }
  end

  private

    def transactions
      @_transactions ||= studio.cash_transactions.where(for: studio.active_cash_transaction_reasons.reportable, created_at: date_range)
    end

    def get_transaction_side of
      return "to_id" if of == "them"
      return "from_id" if of == "others"
    end

    def user_id
      @_user_id ||= user.id
    end

    def verify_transactions_for_date_are_loaded date
      raise CashTransactionsNotLoadedForDate unless date.in?(date_range)
    end
end
