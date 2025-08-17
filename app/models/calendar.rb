class Calendar < ApplicationRecord
  include RandomId, Archivable

  belongs_to :studio

  has_one_attached :file

  validates :start_date, :studio_id, presence: true
  validate :only_one_per_week

  scope :newest, -> { order created_at: :desc }

  private

    def only_one_per_week
      calendar = studio.calendars.find_by(start_date: start_date.beginning_of_week..start_date.end_of_week)
      if calendar.present? && calendar != self
        errors.add(:start_date, "A calendar for this week already exists. Please select another week.")
      end
    end
end
