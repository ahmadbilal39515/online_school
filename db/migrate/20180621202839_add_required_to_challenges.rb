class AddRequiredToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :required, :boolean, null: false, default: false
    remove_column :badge_tasks, :required, :boolean, null: false, default: false
  end
end
