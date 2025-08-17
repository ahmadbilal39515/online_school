class AddSourceIdToClonees < ActiveRecord::Migration[5.2]
  def change
    add_column :categories, :clone_source_id, :bigint
    add_column :plan_template_levels, :clone_source_id, :bigint
    add_column :posts, :clone_source_id, :bigint
  end
end
