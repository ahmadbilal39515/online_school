class AddQuickLinkToChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :challenges, :quick_link, :string, null: false, default: ""
  end
end
