class AddLegacyLinkToSubmissions < ActiveRecord::Migration[5.2]
  def change
    add_column :submissions, :legacy_link, :string, null: false, default: ""
  end
end
