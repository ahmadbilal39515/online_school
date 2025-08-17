class AddIsReportableToCashTransactionReasons < ActiveRecord::Migration[5.2]
  def change
    add_column :cash_transaction_reasons, :is_reportable, :boolean, null: false, default: false
  end
end
