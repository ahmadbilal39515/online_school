class CreateBadgeTasks < ActiveRecord::Migration[5.2]
  def change
    create_table :badge_tasks do |t|
      t.references :milestone, foreign_key: true
      t.string :name, null: false, default: ""
      t.text :description, null: false, default: ""
      t.string :deadline_type, null: false, default: ""
      t.boolean :required
      t.text :points_instructions, null: false, default: ""
      t.integer :points_target

      t.timestamps
    end
  end
end
