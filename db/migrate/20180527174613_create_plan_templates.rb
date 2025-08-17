class CreatePlanTemplates < ActiveRecord::Migration[5.2]
  def change
    create_table :plan_templates do |t|
      t.string :name, null: false, default: ""
      t.references :studio, foreign_key: true
      t.references :creator, index: true, foreign_key: { to_table: :users }
      t.string :status, null: false, default: ""
      t.datetime :status_updated_at

      t.timestamps
    end
  end
end
