class AddDescriptionToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :description, :text, null: false, default: ""
  end
end
