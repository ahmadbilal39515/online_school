class CreateCashBalances < ActiveRecord::Migration[5.2]
  def change
    create_table :cash_balances do |t|
      t.references :user, foreign_key: true
      t.references :studio, foreign_key: true
      t.integer :amount, null: false, default: 0

      t.timestamps
    end
  end
end
