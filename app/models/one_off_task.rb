class OneOffTask < ApplicationRecord
  include Challengeable

  belongs_to :category, optional: true, touch: true

  validates :can_be_completed_by, inclusion: { in: ["creator", "studio"] }

  def locked?
    false
  end

  def available_for user
    can_be_completed_by == "studio" || creator_id == user.id
  end

  def student_created?
    can_be_completed_by == "creator"
  end

  def should_touch_creator
    student_created?
  end
end
