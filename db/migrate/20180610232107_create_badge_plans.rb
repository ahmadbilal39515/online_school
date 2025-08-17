class CreateBadgePlans < ActiveRecord::Migration[5.2]
  def change
    create_table :badge_plans do |t|
      t.references :plan_template, foreign_key: true
      t.references :studio, foreign_key: true
      t.references :user, foreign_key: true
      t.references :start_year, index: true, foreign_key: { to_table: :years }
      t.integer :years, null: false, default: 0

      t.timestamps
    end
  end
end
