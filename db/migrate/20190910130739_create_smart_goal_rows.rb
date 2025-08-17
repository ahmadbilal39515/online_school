class CreateSmartGoalRows < ActiveRecord::Migration[5.2]
  def change
    create_table :smart_goal_rows do |t|
      t.references :smart_method, foreign_key: true
      t.references :user, foreign_key: true
      t.date :date, null: false

      t.timestamps
    end
  end
end
