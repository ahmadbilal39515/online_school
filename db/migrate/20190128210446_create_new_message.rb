class CreateNewMessage < ActiveRecord::Migration[5.2]
  def change
    create_table :messages do |t|
      t.string :random_id, null: false, default: ""
      t.string :title, null: false, default: ""
      t.text :content, null: false, default: ""
      t.references :sender, foreign_key: { to_table: :users }
      t.references :recipient, foreign_key: { to_table: :users }
      t.references :trigger, polymorphic: true

      t.timestamps
    end
  end
end
