class ChangeCashTransactionCommentToText < ActiveRecord::Migration[5.2]
  def change
    change_column :cash_transactions, :comment, :text, null: false, default: ""
  end
end
