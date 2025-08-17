class AddCloneSourceToBadges < ActiveRecord::Migration[5.2]
  def change
    add_reference :badges, :clone_source, foreign_key: { to_table: :badges }
  end
end
