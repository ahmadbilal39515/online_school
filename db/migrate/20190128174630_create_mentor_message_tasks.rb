class CreateMentorMessageTasks < ActiveRecord::Migration[5.2]
  def change
    create_table :mentor_message_tasks do |t|
      t.string :name, null: false, default: ""
      t.text :description, null: false, default: ""
      t.text :points_instructions, null: false, default: ""
      t.integer :points_target

      t.timestamps
    end
  end
end
