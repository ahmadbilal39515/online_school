class ChangeReferencesForSessions < ActiveRecord::Migration[5.2]
  def change
    remove_column :sessions, :studio_year_id, :integer
    add_reference :sessions, :year, index: true
  end
end
