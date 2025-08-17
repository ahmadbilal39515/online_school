class ImproveChallengesStructure < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :status_changed_at, :datetime
    remove_column :challenges, :archived_at, :datetime
    add_reference :challenges, :parent, polymorphic: true, index: true
    remove_reference :badge_tasks, :milestone, index: true
  end
end
