class ChangeAttributesForStatusInBadges < ActiveRecord::Migration[5.2]
  def change
    add_column :badges, :status, :string, null: false, default: ""
    add_column :badges, :status_changed_at, :datetime
    remove_column :badges, :archived_at, :datetime
    remove_column :badges, :published_at, :datetime
  end
end
