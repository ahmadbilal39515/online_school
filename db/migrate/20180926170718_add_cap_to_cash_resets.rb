class AddCapToCashResets < ActiveRecord::Migration[5.2]
  def change
    add_column :cash_resets, :cap, :integer, null: false, default: 0
  end
end
