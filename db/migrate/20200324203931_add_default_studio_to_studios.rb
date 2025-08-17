class AddDefaultStudioToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :is_default_studio, :boolean, null: false, default: false
  end
end
