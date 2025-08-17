class AddSubmissionToRating < ActiveRecord::Migration[5.2]
  def change
    add_reference :ratings, :submission, polymorphic: true
  end
end
