class AddCanEaglesCreateChallengesToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :can_students_create_challenges, :boolean, null: false, default: true
  end
end
