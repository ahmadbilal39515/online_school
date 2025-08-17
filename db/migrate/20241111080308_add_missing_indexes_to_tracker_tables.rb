class AddMissingIndexesToTrackerTables < ActiveRecord::Migration[7.0]
  def change
    # For smart_goal_rows queries
    add_index :smart_goal_rows, [:user_id, :date, :smart_method_id],
      name: 'index_smart_goal_rows_on_user_date_method',
      if_not_exists: true

    # For tracker_notes date range queries
    add_index :tracker_notes, [:user_id, :date],
      name: 'index_tracker_notes_on_user_and_date',
      if_not_exists: true

    # For submissions with challenge filtering
    add_index :submissions, [:user_id, :challenge_id, :updated_at],
      name: 'index_submissions_on_user_challenge_updated',
      if_not_exists: true

    # New indexes for challenge querying performance
    add_index :challenges, [:studio_id, :challengeable_type, :due_date],
      name: 'index_challenges_on_studio_type_due_date',
      if_not_exists: true

    # For peer review filtering in badge assignments
    add_index :peer_reviews, [:reviewer_id, :created_at],
      name: 'index_peer_reviews_on_reviewer_and_date',
      if_not_exists: true

    # For badge plan queries
    add_index :badge_assignments, [:badge_plan_id, :status],
      name: 'index_badge_assignments_on_plan_and_status',
      if_not_exists: true
  end
end
