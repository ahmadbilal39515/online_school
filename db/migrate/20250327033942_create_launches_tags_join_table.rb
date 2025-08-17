class CreateLaunchesTagsJoinTable < ActiveRecord::Migration[7.0]
  def change
    create_join_table :launches, :tags do |t|
      t.index :launch_id
      t.index :tag_id
    end
  end
end
