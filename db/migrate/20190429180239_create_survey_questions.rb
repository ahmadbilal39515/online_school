class CreateSurveyQuestions < ActiveRecord::Migration[5.2]
  def change
    create_table :survey_questions do |t|
      t.text :content, null: false, default: ""
      t.boolean :has_rating, null: false, default: false
      t.boolean :has_comments, null: false, default: false
      t.references :survey_task, foreign_key: true

      t.timestamps
    end
  end
end
