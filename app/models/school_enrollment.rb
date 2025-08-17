class SchoolEnrollment < ApplicationRecord
  belongs_to :user
  belongs_to :school

  has_many :studio_enrollments

  validates :user, :school, presence: true
end
