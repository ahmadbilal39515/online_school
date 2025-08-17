class CreateCashResets < ActiveRecord::Migration[5.2]
  def change
    create_table :cash_resets do |t|
      t.references :studio, foreign_key: true
      t.references :resetter, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
