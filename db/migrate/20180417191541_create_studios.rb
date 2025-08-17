class CreateStudios < ActiveRecord::Migration[5.2]
  def change
    create_table :studios do |t|
      t.references :school, foreign_key: true
      t.string :name, null: false, default: ""
      t.string :weekly_tracker, null: false, default: ""
      t.boolean :uses_badge_planning, null: false, default: false
      t.boolean :uses_eagle_bucks, null: false, default: false
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
