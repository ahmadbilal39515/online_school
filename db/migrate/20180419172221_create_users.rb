class CreateUsers < ActiveRecord::Migration[5.2]
  def change
    create_table :users do |t|
      t.string :first_name, null: false, default: ""
      t.string :last_name, null: false, default: ""
      t.text :notes, null: false, default: ""
      t.string :role, null: false, default: ""
      t.string :email, null: false, default: ""
      t.string :random_id, null: false, default: ""
      t.date :birth_date
      t.string :auth0_uid, null: false, default: ""

      t.timestamps
    end
  end
end
