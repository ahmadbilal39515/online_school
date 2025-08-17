class CreateCouncilMemberships < ActiveRecord::Migration[5.2]
  def change
    create_table :council_memberships do |t|
      t.references :user, foreign_key: true
      t.references :studio, foreign_key: true

      t.timestamps
    end
  end
end
