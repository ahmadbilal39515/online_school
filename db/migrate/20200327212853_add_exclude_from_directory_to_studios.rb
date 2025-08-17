class AddExcludeFromDirectoryToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :is_excluded_from_directory, :boolean, null: false, default: false
  end
end
