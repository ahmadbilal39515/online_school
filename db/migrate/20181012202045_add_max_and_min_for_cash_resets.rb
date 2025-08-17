class AddMaxAndMinForCashResets < ActiveRecord::Migration[5.2]
  def change
    add_column :cash_resets, :min, :integer
    rename_column :cash_resets, :cap, :max
    change_column_default :cash_resets, :max, from: true, to: nil
    change_column_null :cash_resets, :max, from: false, to: true
  end
end
