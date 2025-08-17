class Year < ApplicationRecord
  belongs_to :studio
  has_many :sessions, -> { chronological }, inverse_of: :year

  accepts_nested_attributes_for :sessions, reject_if: :all_blank, allow_destroy: true
  validates_associated :sessions

  scope :chronological, -> { order start_date: :asc }

  validates :start_date, :end_date, presence: true

  def dates_to_s
    start_date.strftime("%b %e, %Y") + " to " + end_date.strftime("%b %e, %Y")
  end
end
