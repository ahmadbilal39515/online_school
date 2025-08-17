class AddInvitesToMentorships < ActiveRecord::Migration[5.2]
  def change
    add_reference :mentorships, :invite, foreign_key: { to_table: :mentor_invites }, index: { unique: true }
  end
end
