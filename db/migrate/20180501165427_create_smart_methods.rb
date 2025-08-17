class CreateSmartMethods < ActiveRecord::Migration[5.2]
  def change
    create_table :smart_methods do |t|
      t.references :category, foreign_key: true
      t.string :name, null: false, default: ""
      t.string :unit_of_measure, null: false, default: ""
      t.string :verb_present_tense, null: false, default: ""
      t.string :verb_past_tense, null: false, default: ""
      t.string :additional_question, null: false, default: ""
      t.string :random_id, null: false, default: ""
      t.integer :points_conversion, null: false, default: 0
      t.date :archived_at

      t.timestamps
    end
  end
end
