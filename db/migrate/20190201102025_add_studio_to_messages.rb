class AddStudioToMessages < ActiveRecord::Migration[5.2]
  def change
    add_reference :messages, :studio, foreign_key: true
  end
end
