class RenameMessagesToPosts < ActiveRecord::Migration[5.2]
  def change
    rename_table :messages, :posts
    rename_table :message_boards, :post_boards
    rename_column :posts, :message_board_id, :post_board_id
    rename_column :studios, :can_students_post_on_message_boards, :can_students_post_on_post_boards
    rename_column :studios, :uses_message_board, :uses_post_board
  end
end
