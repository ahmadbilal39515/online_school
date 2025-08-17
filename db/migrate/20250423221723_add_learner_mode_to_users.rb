class AddLearnerModeToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :learner_mode_enabled, :boolean
  end
end
