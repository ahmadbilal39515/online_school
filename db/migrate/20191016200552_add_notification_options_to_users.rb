class AddNotificationOptionsToUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :notification_settings, :jsonb, null: false, default: {}
    add_index  :users, :notification_settings, using: :gin
  end
end
