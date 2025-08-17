class ChangeMethodPointsToFloat < ActiveRecord::Migration[5.2]
  def change
    change_column :smart_methods, :points_conversion, :float
  end
end
