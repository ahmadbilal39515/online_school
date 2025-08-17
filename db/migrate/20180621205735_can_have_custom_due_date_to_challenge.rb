class CanHaveCustomDueDateToChallenge < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :can_have_custom_due_dates, :boolean, null: false, default: false
  end
end
