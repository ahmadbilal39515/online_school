class RenameRelevanceToImportanceForRatings < ActiveRecord::Migration[5.2]
  def change
    rename_column :ratings, :relevance, :importance
    rename_column :ratings, :content, :learning
  end
end
