class AddClosedAtToQualityScoringTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :quality_scoring_tasks, :closed_at, :datetime
  end
end
