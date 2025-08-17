class AddFieldsToMentorInvites < ActiveRecord::Migration[5.2]
  def change
    add_column :mentor_invites, :nickname, :string, null: false, default: ""
    add_column :mentor_invites, :covenant_content, :text, null: false, default: ""
    add_column :mentor_invites, :first_name, :string, null: false, default: ""
    add_column :mentor_invites, :last_name, :string, null: false, default: ""
  end
end
