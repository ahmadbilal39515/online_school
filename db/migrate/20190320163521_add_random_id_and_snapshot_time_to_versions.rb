class AddRandomIdAndSnapshotTimeToVersions < ActiveRecord::Migration[5.2]
  def change
    add_column :versions, :random_id, :string, null: false, default: ""
    add_index :versions, :random_id, unique: true
    add_column :versions, :object_from, :datetime, null: false
  end
end
