class AddWhereCanStudentsCommentToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :where_can_students_comment, :string, null: false, default: "everywhere"
  end
end
