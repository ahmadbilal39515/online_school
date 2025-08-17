class CreateSessions < ActiveRecord::Migration[5.2]
  def change
    create_table :sessions do |t|
      t.references :studio_year, foreign_key: true
      t.string :name, null: false, default: ""
      t.date :start_date
      t.date :end_date

      t.timestamps
    end
  end
end
