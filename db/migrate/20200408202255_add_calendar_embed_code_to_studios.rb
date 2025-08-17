class AddCalendarEmbedCodeToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :calendar_embed_code, :text, null: false, default: ""
  end
end
