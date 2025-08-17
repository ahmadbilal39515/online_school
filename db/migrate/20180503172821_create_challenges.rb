class CreateChallenges < ActiveRecord::Migration[5.2]
  def change
    create_table :challenges do |t|
      t.references :creator, index: true, foreign_key: { to_table: :users }
      t.references :smart_method, foreign_key: true
      t.string :name, null: false, default: ""
      t.text :description, null: false, default: ""
      t.integer :position
      t.datetime :due_date
      t.datetime :archived_at
      t.integer :clone_source_id
      t.integer :start_at_value
      t.integer :end_at_value
      t.integer :points_reward
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
