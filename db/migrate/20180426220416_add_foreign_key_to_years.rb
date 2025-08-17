class AddForeignKeyToYears < ActiveRecord::Migration[5.2]
  def change
    remove_column :sessions, :year_id
    add_reference :sessions, :year, index: true, foreign_key: true
  end
end
