class AddMentorNotesToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :mentor_notes, :text, null: false, default: ""
  end
end
