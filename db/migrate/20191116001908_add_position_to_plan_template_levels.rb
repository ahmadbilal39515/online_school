class AddPositionToPlanTemplateLevels < ActiveRecord::Migration[5.2]
  def change
    add_column :plan_template_levels, :position, :integer
  end
end
