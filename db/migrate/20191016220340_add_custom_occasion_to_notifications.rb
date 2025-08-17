class AddCustomOccasionToNotifications < ActiveRecord::Migration[5.2]
  def change
    add_column :notifications, :custom_occasion, :string, null: false, default: ""
  end
end
