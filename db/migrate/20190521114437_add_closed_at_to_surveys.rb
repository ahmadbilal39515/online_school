class AddClosedAtToSurveys < ActiveRecord::Migration[5.2]
  def change
    add_column :survey_tasks, :closed_at, :datetime
    add_column :survey_tasks, :results_reviewed_at, :datetime
    remove_column :survey_tasks, :has_reviewed_results, :boolean
  end
end
