class AddPlaceholderCategoryToBadgeAssignments < ActiveRecord::Migration[5.2]
  def change
    add_reference :badge_assignments, :placeholder_category, foreign_key: { to_table: :categories }
  end
end
