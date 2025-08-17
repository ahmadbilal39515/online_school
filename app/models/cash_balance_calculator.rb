class CashBalanceCalculator
  attr_accessor :studio, :user

  def initialize studio:, user:
    @studio = studio
    @user = user
  end

  def at_date date
    balance = 0
    all_transactions.select { |t| t.created_at <= date }.map { |t| balance = t.calculate_new_balance(balance: balance) }
    return balance
  end

  def at_transaction transaction
    balance = 0
    all_transactions.select { |t| t.created_at <= transaction.created_at }.map { |t| balance = t.calculate_new_balance(balance: balance) }
    return balance
  end

  private

    def all_transactions
      @_all_transactions ||= CashTransaction.where(to: user, studio: studio).active
    end
end
