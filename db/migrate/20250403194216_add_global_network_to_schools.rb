class AddGlobalNetworkToSchools < ActiveRecord::Migration[7.0]
  def change
    add_column :schools, :global_network, :boolean, default: false
    add_column :schools, :auto_global_roles, :text, array: true, default: []
  end
end