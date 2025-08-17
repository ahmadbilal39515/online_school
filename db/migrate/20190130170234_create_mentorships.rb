class CreateMentorships < ActiveRecord::Migration[5.2]
  def change
    create_table :mentorships do |t|
      t.references :mentor, foreign_key: { to_table: :users }
      t.references :mentee, foreign_key: { to_table: :users }
      t.string :status, null: false, default: ""
      t.string :random_id, null: false, default: ""

      t.timestamps
    end
  end
end
