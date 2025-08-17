class Mentorship < ApplicationRecord
  include RandomId

  belongs_to :mentor, class_name: "User"
  belongs_to :mentee, class_name: "User"
  belongs_to :studio

  validates :mentor_id, uniqueness: { scope: [:mentee_id, :studio_id] }

  delegate :name, :first_name, :last_name, to: :mentor, prefix: true
  delegate :name, :first_name, :last_name, to: :mentee, prefix: true

  scope :by_studio, -> (studio) { where(studio: studio) }

  def setup_mentor nickname:
    Mentorship.transaction do
      self.assign_attributes({ mentor: User.create!(role: "mentor", nickname: nickname), studio: Current.studio })
      self.randomize_id
      self.save!
      self.mentor.schools << Current.school
      self
    end
  end
end
