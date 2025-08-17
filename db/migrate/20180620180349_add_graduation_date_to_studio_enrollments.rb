class AddGraduationDateToStudioEnrollments < ActiveRecord::Migration[5.2]
  def change
    add_column :studio_enrollments, :graduated_at, :date
  end
end
