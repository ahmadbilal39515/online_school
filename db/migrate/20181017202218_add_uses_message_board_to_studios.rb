class AddUsesMessageBoardToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :uses_message_board, :boolean, null: false, default: false
  end
end
