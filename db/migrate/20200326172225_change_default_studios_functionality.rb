class ChangeDefaultStudiosFunctionality < ActiveRecord::Migration[5.2]
  def change
    rename_column :studios, :is_default_studio, :can_be_used_as_template
  end
end
