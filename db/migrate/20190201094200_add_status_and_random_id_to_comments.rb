class AddStatusAndRandomIdToComments < ActiveRecord::Migration[5.2]
  def change
    add_column :comments, :status, :string, null: false, default: ""
    add_column :comments, :status_changed_at, :datetime
    add_column :comments, :random_id, :string, null: false, default: ""
    add_index :comments, :random_id, unique: true
  end
end
