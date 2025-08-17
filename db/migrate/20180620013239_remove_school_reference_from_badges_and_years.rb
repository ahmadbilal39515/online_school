class RemoveSchoolReferenceFromBadgesAndYears < ActiveRecord::Migration[5.2]
  def change
    remove_reference :years, :school
    remove_reference :badges, :school
  end
end
