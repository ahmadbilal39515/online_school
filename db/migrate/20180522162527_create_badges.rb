class CreateBadges < ActiveRecord::Migration[5.2]
  def change
    create_table :badges do |t|
      t.references :category, foreign_key: true
      t.string :name, null: false, default: ""
      t.string :random_id, null: false, default: ""
      t.text :description, null: false, default: ""
      t.references :creator, index: true, foreign_key: { to_table: :users }
      t.references :school, foreign_key: true
      t.text :requirements, null: false, default: ""
      t.text :approval_process, null: false, default: ""
      t.datetime :archived_at
      t.datetime :published_at

      t.timestamps
    end
  end
end
