class AddPropertiesToNotifications < ActiveRecord::Migration[5.2]
  def change
    add_column :notifications, :properties, :jsonb, null: false, default: {}
    add_index  :notifications, :properties, using: :gin
  end
end
