class AddScopingFieldToComments < ActiveRecord::Migration[5.2]
  def change
    add_reference :comments, :host, foreign_key: true, foreign_key: { to_table: :users }
  end
end
