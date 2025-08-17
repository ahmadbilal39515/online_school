class CreateSpeechIntents < ActiveRecord::Migration[7.0]
  def change
    create_table :speech_intents do |t|
      t.string :name, null: false
      t.string :intent_type, null: false
      t.references :intentable, polymorphic: true, null: false
      t.timestamps
    end
  end
end
