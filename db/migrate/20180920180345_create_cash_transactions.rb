class CreateCashTransactions < ActiveRecord::Migration[5.2]
  def change
    create_table :cash_transactions do |t|
      t.integer :amount, null: false, default: 0
      t.references :to, foreign_key: { to_table: :users }
      t.references :from, foreign_key: { to_table: :users }
      t.references :for, foreign_key: { to_table: :cash_transaction_reasons }
      t.references :studio, foreign_key: true
      t.string :occasion, null: false, default: ""
      t.string :status, null: false, default: ""
      t.datetime :status_changed_at

      t.timestamps
    end
  end
end
