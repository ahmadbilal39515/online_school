class CreateCustomDueDates < ActiveRecord::Migration[5.2]
  def change
    create_table :custom_due_dates do |t|
      t.references :user, foreign_key: true
      t.references :challenge, foreign_key: true
      t.datetime :due_date

      t.timestamps
    end
  end
end
