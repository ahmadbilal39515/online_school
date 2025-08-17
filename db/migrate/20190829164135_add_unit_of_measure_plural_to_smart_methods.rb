class AddUnitOfMeasurePluralToSmartMethods < ActiveRecord::Migration[5.2]
  def change
    add_column :smart_methods, :unit_of_measure_plural, :string, null: false, default: ""
    add_column :smart_methods, :swap_verb_unit_order, :boolean, null: false, default: false
  end
end
