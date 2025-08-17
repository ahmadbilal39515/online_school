class CreateCalendars < ActiveRecord::Migration[5.2]
  def change
    create_table :calendars do |t|
      t.references :studio, foreign_key: true
      t.date :start_date
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
