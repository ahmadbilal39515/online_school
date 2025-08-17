class CreateDonutPoints < ActiveRecord::Migration[5.2]
  def change
    create_table :donut_points do |t|
      t.references :user, foreign_key: true
      t.float :position_x
      t.float :position_y
      t.string :zone, null: false, default: ""
      t.text :content, null: false, default: ""
      t.datetime :archived_at

      t.timestamps
    end
  end
end
