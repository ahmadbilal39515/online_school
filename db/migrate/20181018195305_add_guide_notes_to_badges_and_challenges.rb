class AddGuideNotesToBadgesAndChallenges < ActiveRecord::Migration[5.2]
  def change
    add_column :badges, :guide_notes, :text, null: false, default: ""
    add_column :challenges, :guide_notes, :text, null: false, default: ""
  end
end
