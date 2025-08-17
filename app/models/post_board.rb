class PostBoard < ApplicationRecord
  include RandomId

  belongs_to :studio
  has_many :posts, dependent: :destroy

  def posts_to_display
    posts.active.recently_edited
  end
end
