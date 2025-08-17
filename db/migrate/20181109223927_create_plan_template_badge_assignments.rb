class CreatePlanTemplateBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    create_table :plan_template_badge_assignments do |t|
      t.references :badge, foreign_key: true
      t.references :plan_template_level, foreign_key: true
      t.references :category, foreign_key: true
      t.integer :position

      t.timestamps
    end
  end
end
