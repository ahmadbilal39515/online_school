class AddChallengeIdToReflectionQuestions < ActiveRecord::Migration[5.2]
  def change
    add_reference :donut_points, :challenge, foreign_key: true
  end
end
