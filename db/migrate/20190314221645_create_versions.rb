class CreateVersions < ActiveRecord::Migration[5.2]
  def change
    create_table :versions do |t|
      t.references :item, polymorphic: true
      t.references :user, foreign_key: true
      t.string :event, null: false, default: ""
      t.jsonb :object_attributes, null: false, default: {}

      t.timestamps
    end
  end
end
