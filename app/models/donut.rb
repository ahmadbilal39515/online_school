class Donut
  def initialize points
    @points = points
  end

  def has_completed_zone? zone
    case zone
    when "comfort"
      zones.count(zone) >= 1
    when "challenge"
      zones.count(zone) >= 2
    when "panic"
      false
    end
  end

  def zones
    @_zones ||= @points.pluck(:zone)
  end
end
