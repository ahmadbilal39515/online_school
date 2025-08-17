class Post < ApplicationRecord
  include RandomId, Statusable, Orderable, Versionable, Commentable, Notifiable

  alias_attribute :user, :creator
  alias_attribute :name, :title

  belongs_to :post_board
  belongs_to :creator, class_name: "User"
  has_one :studio, through: :post_board
  has_one :school, through: :studio

  delegate :first_name, to: :creator, prefix: true

  scope :pinned, -> { where is_pinned: true }
  scope :unpinned, -> { where is_pinned: false }

  def pin
    update_attribute(:is_pinned, true)
  end

  def unpin
    update_attribute(:is_pinned, false)
  end

  def notifiable_path *args
    [school, studio, self]
  end

  def additional_notification_recipients
    [creator]
  end

  def should_notify_everyone_in_studio
    true
  end

  def parent
    nil
  end

  def summary
    "#{ creator.name } added a post to the Bulletin Board: #{ title }"
  end
end
