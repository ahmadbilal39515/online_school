class CreateIndividualTasks < ActiveRecord::Migration[5.2]
  def change
    create_table :individual_tasks do |t|
      t.string :name, null: false, default: ""
      t.text :content, null: false, default: ""
      t.references :category, foreign_key: true

      t.timestamps
    end
  end
end
