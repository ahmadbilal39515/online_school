class AddRefIdToCustomDueDates < ActiveRecord::Migration[5.2]
  def change
    add_column :custom_due_dates, :ref_id, :integer
  end
end
