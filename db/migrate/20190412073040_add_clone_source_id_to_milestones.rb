class AddCloneSourceIdToMilestones < ActiveRecord::Migration[5.2]
  def change
    add_reference :milestones, :clone_source, foreign_key: { to_table: :milestones }
  end
end
