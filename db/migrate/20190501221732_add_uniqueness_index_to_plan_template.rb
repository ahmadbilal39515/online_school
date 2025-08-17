class AddUniquenessIndexToPlanTemplate < ActiveRecord::Migration[5.2]
  def change
    add_index :plan_templates, :random_id, unique: true
  end
end
