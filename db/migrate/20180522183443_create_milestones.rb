class CreateMilestones < ActiveRecord::Migration[5.2]
  def change
    create_table :milestones do |t|
      t.references :badge, foreign_key: true
      t.string :name, null: false, default: ""
      t.text :description, null: false, default: ""
      t.datetime :archived_at
      t.datetime :published_at
      t.integer :position

      t.timestamps
    end
  end
end
