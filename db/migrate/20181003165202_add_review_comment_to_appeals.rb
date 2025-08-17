class AddReviewCommentToAppeals < ActiveRecord::Migration[5.2]
  def change
    add_column :cash_appeals, :review_comment, :text, null: false, default: ""
  end
end
