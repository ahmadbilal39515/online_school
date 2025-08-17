class AddUndoerToCashTransactions < ActiveRecord::Migration[5.2]
  def change
    add_reference :cash_transactions, :undoer, index: true, foreign_key: { to_table: :users }
  end
end
