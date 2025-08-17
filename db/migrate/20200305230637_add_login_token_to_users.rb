class AddLoginTokenToUsers < ActiveRecord::Migration[5.2]
  def change
    add_column :users, :login_token, :string, null: false, default: ""
  end
end
