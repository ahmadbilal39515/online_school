class ChangeLegacyLinkToText < ActiveRecord::Migration[5.2]
  def change
    change_column :submissions, :legacy_link, :text, null: false, default: ""
  end
end
