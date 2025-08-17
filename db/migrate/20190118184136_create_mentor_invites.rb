class CreateMentorInvites < ActiveRecord::Migration[5.2]
  def change
    create_table :mentor_invites do |t|
      t.references :user, foreign_key: true
      t.string :mentor_email, null: false, default: ""
      t.string :status, null: false, default: ""
      t.text :content, null: false, default: ""

      t.timestamps
    end
  end
end
