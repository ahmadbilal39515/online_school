class CreateTrackerNotes < ActiveRecord::Migration[5.2]
  def change
    create_table :tracker_notes do |t|
      t.date :date
      t.references :user, foreign_key: true
      t.text :content, null: false, default: ""
      t.references :category, foreign_key: true
      t.string :parent_type, null: false, default: ""

      t.timestamps
    end
  end
end
