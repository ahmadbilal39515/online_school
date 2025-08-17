class CreateStudioEnrollments < ActiveRecord::Migration[5.2]
  def change
    create_table :studio_enrollments do |t|
      t.references :school_enrollment, foreign_key: true
      t.references :studio, foreign_key: true
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end
