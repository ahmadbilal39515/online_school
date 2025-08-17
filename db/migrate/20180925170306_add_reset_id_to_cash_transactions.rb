class AddResetIdToCashTransactions < ActiveRecord::Migration[5.2]
  def change
    add_reference :cash_transactions, :cash_reset, foreign_key: true
    add_column :cash_transactions, :comment, :string, null: false, default: ""
  end
end
