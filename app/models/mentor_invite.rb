class MentorInvite < ApplicationRecord
  include RandomId, MessageTrigger
  attr_accessor :covenant_signature

  after_create :send_invite_and_create_message

  belongs_to :user
  belongs_to :studio
  has_one :school, through: :studio

  validates :first_name, :last_name, :mentor_email, :nickname, :covenant_content, presence: true
  validates :status, inclusion: { in: ["sent", "accepted"] }

  scope :pending, -> { where status: "sent" }

  delegate :name, :first_name, :last_name, to: :user, prefix: true
  delegate :name, :address, to: :school, prefix: true
  delegate :mentor_intro_video, to: :studio, prefix: true, allow_nil: true

  def mentor
    User.find_by(email: mentor_email).presence || NoUser.new
  end

  def accept mentor, password
    MentorInvite.transaction do
      update_attribute(:status, "accepted")
      mentor.create_and_add_to_auth0(school: school, password: password) if mentor.new_record?
      Mentorship.create!(mentor: mentor, mentee: user, invite: self)
      Message.find_by(trigger: self).update!(recipient: mentor)
      mentor
    end
  end

  def mentee_e_signature_time
    created_at
  end

  private

    def send_invite_and_create_message
      NotificationsMailer.new_mentor_invite(self).deliver_now
      Message.create!(sender: user, recipient: nil, trigger: self, studio: studio,
        title: "Thank you and Welcome", content: welcome_message)
    end
end
