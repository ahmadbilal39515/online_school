class AddCanEditHistoryToUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :can_edit_history, :boolean, null: false, default: false
  end
end
