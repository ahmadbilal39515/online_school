class Session < ApplicationRecord
  belongs_to :year
  has_many :badge_assignments

  validates :start_date, :end_date, presence: true

  scope :chronological, -> { order start_date: :asc }
  scope :already_ended, -> { where("sessions.end_date < ?", Date.current) }

  def name_and_dates
    "Session #{ chronological_index }: #{dates_to_s}"
  end

  def dates_to_s short: false
    return start_date.strftime("%b %e") + " to " + end_date.strftime("%b %e") if short
    start_date.strftime("%b %e, %Y") + " to " + end_date.strftime("%b %e, %Y")
  end

  def chronological_index
    year.sessions.index(self) + 1
  end

  def weeks
    WeekFactory.new(start_date: start_date, end_date: end_date, session: self).get_weeks
  end
end
