class CanStudentsPostOnBulletinBoardToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :can_students_post_on_message_boards, :boolean, null: false, default: true
  end
end
