class CreateSchools < ActiveRecord::Migration[5.2]
  def change
    create_table :schools do |t|
      t.string :name, null: false, default: ""
      t.string :city, null: false, default: ""
      t.string :region, null: false, default: ""
      t.string :zip, null: false, default: ""
      t.string :country, null: false, default: ""
      t.string :time_zone, null: false, default: ""
      t.string :attendee_singular, null: false, default: ""
      t.string :attendee_plural, null: false, default: ""
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
