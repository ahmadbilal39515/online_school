class CreateAccessAndUseAgreements < ActiveRecord::Migration[7.0]
  def change
    create_table :access_and_use_agreements do |t|
      t.references :user, null: false, foreign_key: true
      t.boolean :signed, default: false, null: false
      t.string :signature

      t.timestamps
    end
  end
end
