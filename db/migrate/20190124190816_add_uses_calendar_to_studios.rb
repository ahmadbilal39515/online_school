class AddUsesCalendarToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :uses_calendar, :boolean, null: false, default: true
  end
end
