class AddUndoneAtToCashTransactions < ActiveRecord::Migration[5.2]
  def change
    add_column :cash_transactions, :undone_at, :datetime
  end
end
