class RemoveAssigneesCountCounterCache < ActiveRecord::Migration[5.2]
  def change
    remove_column :challenges, :assignees_count, :integer, null: false, default: 0
  end
end
