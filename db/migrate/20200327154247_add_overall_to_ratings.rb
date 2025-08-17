class AddOverallToRatings < ActiveRecord::Migration[5.2]
  def change
    add_column :ratings, :overall, :integer
  end
end
