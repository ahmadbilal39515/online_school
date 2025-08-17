class CashUserFacade
  attr_reader :user, :studio, :start_date, :end_date

  delegate :first_name, :name, :id, to: :user, prefix: true

  def initialize user, studio, start_date=nil, end_date=nil
    @user = user
    @studio = studio
    @start_date = parse_date(start_date).try(:beginning_of_day) || CalendarManager.new(studio: studio).last_active_session.start_date || Date.current.beginning_of_week
    @end_date = parse_date(end_date).try(:end_of_day) || CalendarManager.new(studio: studio).last_active_session.end_date || Date.current.end_of_week
  end

  def balance
    user.cash_balance_for(studio).amount
  end

  def transactions
    @_transactions ||= CashTransaction.where(from: user, studio: studio, created_at: start_date..end_date).or(CashTransaction.where(to: user, studio: studio, created_at: start_date..end_date)).includes(:for, :appeal, from: {avatar_attachment: :blob}, to: {avatar_attachment: :blob}).newest
  end

  def transactions_since_last_reset
    transactions.where(created_at: last_reset_date..Time.current)
  end

  def asked_of_others_total
    ts = transactions.select { |t| t.occasion == "ask" && t.from_id == user.id }
    CashCalculator.new.total_for(ts)
  end

  def asked_of_you_total
    ts = transactions.select { |t| t.occasion == "ask" && t.to_id == user.id }
    CashCalculator.new.total_for(ts)
  end

  def earned_total
    ts = transactions.select { |t| t.occasion == "give" && t.to_id == user.id }
    CashCalculator.new.total_for(ts)
  end

  def last_reset_date
    CashReset.where(studio: studio).last.try(:created_at) || studio.created_at
  end

  def balance_at_transaction transaction
    balance_calculator.at_transaction(transaction)
  end

  private

    def parse_date date
      Time.zone.parse(date).to_date if date.present?
    end

    def balance_calculator
      @_balance_calculator ||= CashBalanceCalculator.new(studio: studio, user: user)
    end
end
