class ChangeDefaultFor360s < ActiveRecord::Migration[5.2]
  def change
    change_column_default :studios, :uses_360_surveys, from: true, to: false
  end
end
