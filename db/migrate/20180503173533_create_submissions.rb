class CreateSubmissions < ActiveRecord::Migration[5.2]
  def change
    create_table :submissions do |t|
      t.text :title, null: false, default: ""
      t.text :content, null: false, default: ""
      t.references :submittable, polymorphic: true
      t.references :user, foreign_key: true
      t.datetime :archived_at
      t.string :type, null: false, default: ""
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
