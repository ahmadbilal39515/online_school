class RemoveNullConstraintFromPointsInSubmissions < ActiveRecord::Migration[5.2]
  def down
    change_column_default :submissions, :points_earned, 0
    change_column_null :submissions, :points_earned, false
  end

  def up
    change_column_default :submissions, :points_earned, nil
    change_column_null :submissions, :points_earned, true
  end
end
