class CreateStudioYears < ActiveRecord::Migration[5.2]
  def change
    create_table :studio_years do |t|
      t.references :studio, foreign_key: true
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end
