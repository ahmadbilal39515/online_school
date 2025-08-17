class AddRandomIdToMentorInvites < ActiveRecord::Migration[5.2]
  def change
    add_column :mentor_invites, :random_id, :string, null: false, default: ""
    add_index :mentor_invites, :random_id, unique: true
  end
end
