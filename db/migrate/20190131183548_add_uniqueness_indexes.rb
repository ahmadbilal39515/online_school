class AddUniquenessIndexes < ActiveRecord::Migration[5.2]
  def change
    add_index :submissions, [:challenge_id, :user_id], unique: true
    add_index :custom_due_dates, [:user_id, :challenge_id], unique: true
    add_index :badge_assignments, [:badge_plan_id, :badge_id], unique: true
    add_index :studio_enrollments, [:studio_id, :school_enrollment_id], unique: true
    add_index :users, [:email], unique: true
    add_index :users, [:auth0_uid], unique: true
    add_index :badges, :random_id, unique: true
    add_index :calendars, :random_id, unique: true
    add_index :cash_transaction_reasons, :random_id, unique: true
    add_index :categories, :random_id, unique: true
    add_index :challenges, :random_id, unique: true
    add_index :posts, :random_id, unique: true
    add_index :post_boards, :random_id, unique: true
    add_index :schools, :random_id, unique: true
    add_index :smart_methods, :random_id, unique: true
    add_index :studios, :random_id, unique: true
    add_index :users, :random_id, unique: true
  end
end
