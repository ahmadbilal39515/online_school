class AddWelcomeMessageToMentorInvite < ActiveRecord::Migration[5.2]
  def change
    add_column :mentor_invites, :welcome_message, :text, null: false, default: ""
  end
end
