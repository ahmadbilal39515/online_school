class MakeRatingAndCommentsOptionalInSurveys < ActiveRecord::Migration[5.2]
  def change
    remove_column :survey_questions, :has_rating, :boolean
    remove_column :survey_questions, :has_comments, :boolean
    add_column :survey_questions, :comment, :string, null: false, default: ""
    add_column :survey_questions, :rating, :string, null: false, default: ""
  end
end
