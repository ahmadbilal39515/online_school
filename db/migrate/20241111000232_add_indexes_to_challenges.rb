class AddIndexesToChallenges < ActiveRecord::Migration[7.0]
  def change
    add_index :challenges, [:challengeable_type, :creator_id], name: 'index_challenges_on_type_and_creator'
    add_index :challenges, [:due_date, :status], name: 'index_challenges_on_due_date_and_status'
    add_index :challenges, [:challengeable_type, :status], name: 'index_challenges_on_type_and_status'
    add_index :challenges, [:studio_id, :due_date], name: 'index_challenges_on_studio_and_due_date'
    add_index :challenges, [:studio_id, :status], name: 'index_challenges_on_studio_and_status'
    add_index :challenges, [:parent_id, :challengeable_type], name: 'index_challenges_on_parent_and_type'
    add_index :challenges, [:studio_id, :required], name: 'index_challenges_on_studio_and_required'
  end
end
