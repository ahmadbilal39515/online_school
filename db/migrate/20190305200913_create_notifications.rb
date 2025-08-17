class CreateNotifications < ActiveRecord::Migration[5.2]
  def change
    create_table :notifications do |t|
      t.references :notifiable, polymorphic: true, index: true
      t.references :recipient, foreign_key: { to_table: :users }
      t.references :triggerer, foreign_key: { to_table: :users }
      t.datetime :read_at
      t.datetime :clicked_at
      t.datetime :emailed_at

      t.timestamps
    end
  end
end
