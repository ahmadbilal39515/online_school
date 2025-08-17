class AddArchivedAtToModels < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :archived_at, :datetime
    add_column :categories, :archived_at, :datetime
  end
end
