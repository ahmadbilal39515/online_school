class CreateSmartGoals < ActiveRecord::Migration[5.2]
  def change
    create_table :smart_goals do |t|
      t.references :smart_method, foreign_key: true
      t.integer :start_at_value
      t.integer :end_at_value

      t.timestamps
    end
  end
end
