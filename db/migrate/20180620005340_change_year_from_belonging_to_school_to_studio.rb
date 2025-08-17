class ChangeYearFromBelongingToSchoolToStudio < ActiveRecord::Migration[5.2]
  def change
    add_reference :years, :studio, index: true
    add_reference :badges, :studio, index: true
  end
end
