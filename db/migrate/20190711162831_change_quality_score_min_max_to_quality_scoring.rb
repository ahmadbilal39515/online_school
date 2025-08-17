class ChangeQualityScoreMinMaxToQualityScoring < ActiveRecord::Migration[5.2]
  def change
    remove_column :survey_tasks, :min_quality_score, :integer
    remove_column :survey_tasks, :max_quality_score, :integer
    add_column :quality_scoring_tasks, :min_quality_score, :integer
    add_column :quality_scoring_tasks, :max_quality_score, :integer
  end
end
