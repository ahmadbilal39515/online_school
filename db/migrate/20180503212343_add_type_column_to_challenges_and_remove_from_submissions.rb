class AddTypeColumnToChallengesAndRemoveFromSubmissions < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :type, :string, null: false, default: ""
    remove_column :submissions, :type, :string, null: false, default: ""
  end
end
