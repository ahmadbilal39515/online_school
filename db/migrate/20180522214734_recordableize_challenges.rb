class RecordableizeChallenges < ActiveRecord::Migration[5.2]
  def change
    add_reference :challenges, :studio
    add_reference :challenges, :school
    add_column :challenges, :status, :string, null: false, default: ""
    remove_column :challenges, :name, :string, null: false, default: ""
    remove_column :challenges, :description, :text, null: false, default: ""
    remove_column :challenges, :type, :string, null: false, default: ""
    remove_column :challenges, :position, :integer
    remove_column :challenges, :start_at_value, :datetime
    remove_column :challenges, :end_at_value, :datetime
    remove_reference :challenges, :smart_method
  end
end
