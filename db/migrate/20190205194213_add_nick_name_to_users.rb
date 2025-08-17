class AddNickNameToUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :nickname, :string, null: false, default: ""
    add_reference :mentor_invites, :studio, index: true
    add_index :mentorships, [:mentor_id, :mentee_id], unique: true
  end
end
