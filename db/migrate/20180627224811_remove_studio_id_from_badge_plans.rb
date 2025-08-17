class RemoveStudioIdFromBadgePlans < ActiveRecord::Migration[5.2]
  def change
    remove_reference :badge_plans, :studio
  end
end
