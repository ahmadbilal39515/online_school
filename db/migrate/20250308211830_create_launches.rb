class CreateLaunches  < ActiveRecord::Migration[7.0]
  def change
    create_table :launches do |t|
      t.string :name, default: "", null: false
      t.text :description, default: "", null: false
      t.bigint :category_id
      t.bigint :milestone_id
      t.integer :ref_id
      t.integer :position
      t.string :can_be_completed_by, default: "", null: false
      t.integer :points_target
      t.text :points_instructions, default: "", null: false


      t.timestamps
    end
  end
end
