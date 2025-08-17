class CreateBadgeSubmissions < ActiveRecord::Migration[5.2]
  def change
    create_table :badge_submissions do |t|
      t.references :user, foreign_key: true
      t.references :badge, foreign_key: true
      t.text :content, null: false, default: ""
      t.text :legacy_link, null: false, default: ""

      t.timestamps
    end
  end
end
