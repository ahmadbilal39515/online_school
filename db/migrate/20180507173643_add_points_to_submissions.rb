class AddPointsToSubmissions < ActiveRecord::Migration[5.2]
  def change
    add_column :submissions, :points_earned, :integer, null: false, default: 0
    rename_column :submissions, :score, :value_achieved
  end
end
