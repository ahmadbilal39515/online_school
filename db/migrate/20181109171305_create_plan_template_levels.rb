class CreatePlanTemplateLevels < ActiveRecord::Migration[5.2]
  def change
    create_table :plan_template_levels do |t|
      t.references :plan_template, foreign_key: true
      t.string :name, null: false, default: ""

      t.timestamps
    end
  end
end
