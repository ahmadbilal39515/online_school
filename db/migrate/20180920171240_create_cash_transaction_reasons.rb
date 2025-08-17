class CreateCashTransactionReasons < ActiveRecord::Migration[5.2]
  def change
    create_table :cash_transaction_reasons do |t|
      t.string :description, null: false, default: ""
      t.references :studio, foreign_key: true
      t.string :random_id, null: false, default: ""
      t.string :status, null: false, default: ""
      t.datetime :status_changed_at
      t.string :occasion, null: false, default: ""

      t.timestamps
    end
  end
end
