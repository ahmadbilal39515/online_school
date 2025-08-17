class CashStudioReport
  attr_reader :studio, :start_date, :end_date

  def initialize studio, start_date=nil, end_date=nil
    @studio = studio
    @start_date = parse_date(start_date).try(:beginning_of_day) || CalendarManager.new(studio: studio).last_active_session.start_date || Date.current.beginning_of_week
    @end_date = parse_date(end_date).try(:end_of_day) || CalendarManager.new(studio: studio).last_active_session.end_date || Date.current.end_of_week
  end

  def active?
    transactions.present?
  end

  def students
    @studio.students.alphabetically
  end

  def transactions
    @_transactions ||= CashTransaction.where(studio: studio, created_at: @start_date..@end_date).includes({from: [avatar_attachment: :blob]}, {to: [avatar_attachment: :blob]}, :for, :appeal).newest
  end

  def reportable_transactions
    @_reportable_transactions ||= transactions.where(for: reasons.reportable)
  end

  def transactions_since_last_reset
    transactions.where(created_at: last_reset_date..Time.current).newest
  end

  def asked_of_others_per_student
    students.map { |s| CashCalculator.new.total_for(reportable_transactions.select { |t| t.from == s && t.occasion == "ask" }) }
  end

  def asked_of_them_per_student
    students.map { |s| -(CashCalculator.new.total_for(reportable_transactions.select { |t| t.to == s && t.occasion == "ask" })) }
  end

  def transactions_for_heatmap
    array = []
    students.each_with_index do |student, index|
      students.each_with_index do |nested_student, nested_index|
        total = CashCalculator.new.total_for reportable_transactions.select { |t| t.occasion == "ask" && t.from == student && t.to == nested_student }
        color = (student == nested_student) ? '#dddddd' : ''
        array.push({ x: nested_index , y: index, value: total, color: color })
      end
    end
    return array.to_json
  end

  private

    def parse_date param
      Time.zone.parse(param).to_date if param.present?
    end

    def last_reset
      CashReset.where(studio: studio).last
    end

    def last_reset_date
      CashReset.where(studio: studio).last.try(:created_at) || studio.created_at
    end

    def reasons
      studio.active_cash_transaction_reasons
    end
end
