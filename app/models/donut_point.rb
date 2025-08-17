class DonutPoint < ApplicationRecord
  include Archivable

  belongs_to :user
  belongs_to :challenge

  PNG_DIMS = { width: 433, height: 483 }
  SIZE = 15

  def left
    position_x + (PNG_DIMS[:width] / 2) - (SIZE / 2)
  end

  def top
    position_y + (PNG_DIMS[:height] / 2) - (SIZE / 2)
  end

  def locked?
    created_at.present? && (Time.zone.now > created_at.end_of_week)
  end
end
