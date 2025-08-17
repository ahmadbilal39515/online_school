class CreateMessages < ActiveRecord::Migration[5.2]
  def change
    create_table :messages do |t|
      t.string :random_id, null: false, default: ""
      t.string :title, null: false, default: ""
      t.string :status, null: false, default: ""
      t.datetime :status_changed_at
      t.text :content, null: false, default: ""
      t.references :message_board, foreign_key: true
      t.references :creator, foreign_key: { to_table: :users }
      t.boolean :is_pinned, null: false, default: false

      t.timestamps
    end
  end
end
