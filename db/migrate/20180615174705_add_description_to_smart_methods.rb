class AddDescriptionToSmartMethods < ActiveRecord::Migration[5.2]
  def change
    add_column :smart_methods, :description, :text, null: false, default: ""
  end
end
