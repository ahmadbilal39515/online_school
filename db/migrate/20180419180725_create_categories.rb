class CreateCategories < ActiveRecord::Migration[5.2]
  def change
    create_table :categories do |t|
      t.string :name, null: false, default: ""
      t.string :random_id, null: false, default: ""
      t.references :studio, foreign_key: true

      t.timestamps
    end
  end
end
