class AddScoreToSubmissions < ActiveRecord::Migration[5.2]
  def change
    add_column :submissions, :score, :integer
    add_column :submissions, :additional_answer, :text, null: false, default: ""
  end
end
