class StudioEnrollment < ApplicationRecord
  belongs_to :school_enrollment
  belongs_to :studio

  has_one :user, through: :school_enrollment

  delegate :name, to: :studio, prefix: true

  validates :studio, :school_enrollment, presence: true
  validates :studio_id, uniqueness: { scope: :school_enrollment_id }

  scope :active, -> { where(end_date: nil).or(where("end_date > ?", Date.tomorrow)) }
  scope :with_active_studio, -> { joins(:studio).merge(Studio.active) }

  def set_as_primary
    school_enrollment.studio_enrollments.update_all(is_primary_studio: false)
    reload
    update_attribute :is_primary_studio, true
  end
end
