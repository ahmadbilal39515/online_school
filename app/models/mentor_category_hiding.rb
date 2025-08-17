class MentorCategoryHiding < ApplicationRecord
  belongs_to :category, touch: true
  belongs_to :studio, touch: true
end
