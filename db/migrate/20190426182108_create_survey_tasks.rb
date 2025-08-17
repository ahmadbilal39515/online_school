class CreateSurveyTasks < ActiveRecord::Migration[5.2]
  def change
    create_table :survey_tasks do |t|
      t.string :name, null: false, default: ""
      t.text :description, null: false, default: ""
      t.datetime :start_at
      t.boolean :has_quality_scoring, null: false, default: false

      t.timestamps
    end
  end
end
