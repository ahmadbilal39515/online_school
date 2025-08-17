class CreateRatings < ActiveRecord::Migration[5.2]
  def change
    create_table :ratings do |t|
      t.references :rateable, polymorphic: true
      t.references :user, foreign_key: true
      t.integer :fun
      t.integer :relevance
      t.integer :content
      t.text :comment

      t.timestamps
    end
  end
end
