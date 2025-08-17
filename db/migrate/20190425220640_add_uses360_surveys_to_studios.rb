class AddUses360SurveysToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :uses_360_surveys, :boolean, default: true, null: false
  end
end
