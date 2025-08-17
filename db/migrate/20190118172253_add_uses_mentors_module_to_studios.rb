class AddUsesMentorsModuleToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :uses_mentors_module, :boolean, null: false, default: false
  end
end
