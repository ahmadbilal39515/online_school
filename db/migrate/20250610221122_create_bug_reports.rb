class CreateBugReports < ActiveRecord::Migration[7.0]
  def change
    create_table :bug_reports do |t|
      t.text :description
      t.string :bug_type
      t.string :url

      t.timestamps
    end
  end
end
