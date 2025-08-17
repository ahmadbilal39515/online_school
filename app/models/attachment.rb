class Attachment < ApplicationRecord
  belongs_to :school
  belongs_to :user

  has_one_attached :content
end
