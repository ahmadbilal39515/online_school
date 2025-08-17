class RenameYearsToNumberOfYearsInBadgePlan < ActiveRecord::Migration[5.2]
  def change
    rename_column :badge_plans, :years, :number_of_years
  end
end
