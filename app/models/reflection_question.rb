class ReflectionQuestion < ApplicationRecord
  include Challengeable

  belongs_to :category, optional: true

  def name
    "Reflection Question"
  end

  def locked?
    created_at.present? && !Time.current.between?(due_date.beginning_of_day, due_date.end_of_day)
  end

  def category
    NoCategory.new
  end

  def donut_points user
    DonutPoint.where(user: user, challenge: challenge).active.order(created_at: :asc)
  end

  def description
    content
  end

  def points_target
    0
  end

  def points_instructions
    false
  end

  def can_have_points_claimed
    false
  end

  def show_template
    "reflection_questions/show"
  end
end
