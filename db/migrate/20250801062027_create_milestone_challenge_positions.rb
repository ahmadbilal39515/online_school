class CreateMilestoneChallengePositions < ActiveRecord::Migration[7.0]
  def change
    create_table :milestone_challenge_positions do |t|
      t.references :milestone, null: false, foreign_key: true
      t.references :challengeable, polymorphic: true, null: false
      t.integer :position
      t.timestamps
    end
  end
end
