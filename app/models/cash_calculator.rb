class CashCalculator
  def initialize
  end

  def total_for transactions
    return 0 if transactions.nil?
    transactions.select{ |t| t.active? }.map(&:amount).inject(0){ |sum, x| sum + x }
  end
end
