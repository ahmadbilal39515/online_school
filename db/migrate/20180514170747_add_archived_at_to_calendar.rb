class AddArchivedAtToCalendar < ActiveRecord::Migration[5.2]
  def change
    add_column :calendars, :archived_at, :datetime
  end
end
