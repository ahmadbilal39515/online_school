class TrackerNote < ApplicationRecord
  belongs_to :user, touch: true
  belongs_to :category
  belongs_to :parent, polymorphic: true

  validates :parent_type, inclusion: { in: ["Badge", "SmartMethod", "Category"] }

  def locked?
    date.present? && (Time.zone.now > date.end_of_week)
  end

  def idify
    "tracker_note_for_category_#{ category.id }_#{ parent.class.name.underscore }_#{ parent.id }"
  end
end
