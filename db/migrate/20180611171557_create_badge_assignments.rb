class CreateBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    create_table :badge_assignments do |t|
      t.references :user, foreign_key: true
      t.references :session, foreign_key: true
      t.references :badge, foreign_key: true
      t.string :status, null: false, default: ""
      t.references :approver, index: true, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
