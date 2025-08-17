class CreateCashAppeals < ActiveRecord::Migration[5.2]
  def change
    create_table :cash_appeals do |t|
      t.references :cash_transaction, foreign_key: true
      t.references :user, foreign_key: true
      t.references :reviewer, index: true, foreign_key: { to_table: :users }
      t.text :comment, null: false, default: ""
      t.string :status, null: false, default: ""
      t.datetime :status_changed_at
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
