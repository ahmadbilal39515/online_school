class ColorForStatus
  attr_accessor :status

  def initialize status
    @status = status
  end

  def call
    case status
    when "transfer"
      "#dce0e0"
    when "approved"
      "#27ae60"
    when "in_review"
      "#4D43C1"
    when "denied"
      "#e74c3c"
    when "in_progress"
      "#3498db"
    end
  end
end
