class AddRevieweeGroupToSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :survey_tasks, :reviewee_group_type, :string, null: false, default: ""
  end
end
