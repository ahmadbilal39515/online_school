class AddMessageTitleToMentorMessageTasks < ActiveRecord::Migration[5.2]
  def change
    add_column :mentor_message_tasks, :message_title, :string, null: false, default: ""
  end
end
