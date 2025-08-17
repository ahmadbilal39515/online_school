class AddFormatToMethods < ActiveRecord::Migration[5.2]
  def change
    add_column :smart_methods, :structure, :string, null: false, default: ""
  end
end
