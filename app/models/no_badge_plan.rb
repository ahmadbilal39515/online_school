class NoBadgePlan
  def persisted?
    false
  end

  def badges
    Badge.none
  end

  def categories
    Category.none
  end

  def assignments
    BadgeAssignment.none
  end

  def cache_key
    "no_badge_plan"
  end

  def id
    0
  end
  
  def updated_at
    nil
  end
end
