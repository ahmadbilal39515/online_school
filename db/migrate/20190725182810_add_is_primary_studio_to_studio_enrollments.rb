class AddIsPrimaryStudioToStudioEnrollments < ActiveRecord::Migration[5.2]
  def change
    add_column :studio_enrollments, :is_primary_studio, :boolean, null: false, default: false
  end
end
