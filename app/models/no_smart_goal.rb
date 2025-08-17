class NoSmartGoal
  attr_reader :smart_method, :due_date

  def initialize args={}
    @smart_method = args[:smart_method]
    @due_date = args[:due_date]
  end

  def points_earned
    ""
  end

  def end_at_value
    ""
  end

  def to_model
    SmartGoal.new
  end

  def persisted?
    false
  end

  def overdue
    false
  end
end
