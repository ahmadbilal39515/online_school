class MentorMessageTask < ApplicationRecord
  include Challengeable

  belongs_to :category, optional: true

  def category
    NoCategory.new(name: "Mentorship Challenges")
  end

  def allows_peer_approvals
    false
  end

  private

    def send_message_to_mentors submission
      submission.user_mentors.each do |mentor|
        Message.create!(sender: submission.user, recipient: mentor,
          content: submission.content, title: message_title,
          trigger: submission, studio: studio)
      end
    end
end
