class AddReporterFieldsToBugReports < ActiveRecord::Migration[7.0]
  def change
    add_column :bug_reports, :reporter_name, :string
    add_column :bug_reports, :reporter_email, :string, null: false, default: ""
  end
end
