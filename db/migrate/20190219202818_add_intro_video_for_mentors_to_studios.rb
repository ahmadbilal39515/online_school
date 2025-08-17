class AddIntroVideoForMentorsToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :mentor_intro_video, :string, null: false, default: ""
  end
end
