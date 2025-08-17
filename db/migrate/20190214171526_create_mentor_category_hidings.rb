class CreateMentorCategoryHidings < ActiveRecord::Migration[5.2]
  def change
    create_table :mentor_category_hidings do |t|
      t.references :category, foreign_key: true
      t.references :studio, foreign_key: true

      t.timestamps
    end
  end
end
