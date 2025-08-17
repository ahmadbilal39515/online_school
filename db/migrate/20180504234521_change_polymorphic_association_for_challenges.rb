class ChangePolymorphicAssociationForChallenges < ActiveRecord::Migration[5.2]
  def change
    add_reference :challenges, :challengeable, polymorphic: true, index: true
    remove_reference :submissions, :submittable, polymorphic: true
    add_reference :submissions, :challenge, foreign_key: true
  end
end
