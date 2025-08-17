class AddCouncilOnlyToCashTransactionReasons < ActiveRecord::Migration[5.2]
  def change
    add_column :cash_transaction_reasons, :is_council_only, :boolean, null: false, default: false
  end
end
