class CreateNotificationSubscriptions < ActiveRecord::Migration[5.2]
  def change
    create_table :notification_subscriptions do |t|
      t.references :subscribable, polymorphic: true, index: { name: 'index_notification_subscriptions_on_subscribable_type_and_id' }
      t.references :user, foreign_key: true
      t.references :host, foreign_key: true, foreign_key: { to_table: :users }
      t.boolean :is_subscribed, null: false, default: true

      t.timestamps
    end

    add_index :notification_subscriptions, [:subscribable_id, :subscribable_type, :user_id, :host_id], unique: true, name: 'index_notification_subscriptions_unique_attribtes'
  end
end
