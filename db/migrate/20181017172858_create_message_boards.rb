class CreateMessageBoards < ActiveRecord::Migration[5.2]
  def change
    create_table :message_boards do |t|
      t.references :studio, foreign_key: true
      t.string :name, null: false, default: ""
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
