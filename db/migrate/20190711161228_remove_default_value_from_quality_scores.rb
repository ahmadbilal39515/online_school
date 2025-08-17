class RemoveDefaultValueFromQualityScores < ActiveRecord::Migration[5.2]
  def down
    change_column_default :survey_quality_scores, :score, 0
    change_column_null :survey_quality_scores, :score, false
  end

  def up
    change_column_default :survey_quality_scores, :score, nil
    change_column_null :survey_quality_scores, :score, true
  end
end
