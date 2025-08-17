class AddBadgeAssignmentReferencesToBadgeSubmissions < ActiveRecord::Migration[5.2]
  def change
    add_reference :badge_submissions, :badge_assignment, foreign_key: true
    remove_reference :badge_submissions, :badge
    remove_reference :badge_submissions, :user
  end
end
