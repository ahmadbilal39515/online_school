class AddCloneSourceIdToStudios < ActiveRecord::Migration[5.2]
  def change
    add_reference :studios, :clone_source, foreign_key: false
  end
end
