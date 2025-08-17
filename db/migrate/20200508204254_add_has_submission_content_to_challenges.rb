class AddHasSubmissionContentToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :can_have_submission_content, :boolean, null: false, default: true
    add_column :badges, :can_have_submission_content, :boolean, null: false, default: true
  end
end
