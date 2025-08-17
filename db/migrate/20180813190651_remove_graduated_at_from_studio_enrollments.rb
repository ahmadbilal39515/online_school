class RemoveGraduatedAtFromStudioEnrollments < ActiveRecord::Migration[5.2]
  def change
    remove_column :studio_enrollments, :graduated_at
  end
end
