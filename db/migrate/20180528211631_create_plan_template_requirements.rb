class CreatePlanTemplateRequirements < ActiveRecord::Migration[5.2]
  def change
    create_table :plan_template_requirements do |t|
      t.references :plan_template, foreign_key: true
      t.references :category, foreign_key: true
      t.integer :number_of_badges, null: false, default: 0

      t.timestamps
    end
  end
end
