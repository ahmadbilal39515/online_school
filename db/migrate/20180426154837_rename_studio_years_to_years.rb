class RenameStudioYearsToYears < ActiveRecord::Migration[5.2]
  def change
    rename_table :studio_years, :years
    remove_column :years, :studio_id
    add_reference :years, :school, index: true
  end
end
