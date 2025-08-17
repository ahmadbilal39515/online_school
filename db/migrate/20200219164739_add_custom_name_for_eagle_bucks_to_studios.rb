class AddCustomNameForEagleBucksToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :custom_name_for_eagle_bucks, :string, null: false, default: ""
  end
end
