class AddDefaultToScores < ActiveRecord::Migration[5.2]
  def change
    change_column_null :survey_quality_scores, :score, false
    change_column_default :survey_quality_scores, :score, from: nil, to: 0
  end
end
