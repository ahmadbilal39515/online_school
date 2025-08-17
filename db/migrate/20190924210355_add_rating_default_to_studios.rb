class AddRatingDefaultToStudios < ActiveRecord::Migration[5.2]
  def change
    add_column :studios, :use_ratings_by_default, :string, null: false, default: "enabled"
  end
end
