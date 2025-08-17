class ChangeSmartGoalsToDecimals < ActiveRecord::Migration[5.2]
  def up
    change_column :smart_goals, :start_at_value, :float
    change_column :smart_goals, :end_at_value, :float
    change_column :submissions, :value_achieved, :float
  end

    def down
    change_column :smart_goals, :start_at_value, :integer
    change_column :smart_goals, :end_at_value, :integer
    change_column :submissions, :value_achieved, :integer
  end
end
