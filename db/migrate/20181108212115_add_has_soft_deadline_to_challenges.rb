class AddHasSoftDeadlineToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :has_soft_deadline, :boolean, null: false, default: false
  end
end
