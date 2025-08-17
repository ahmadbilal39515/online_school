module Orderable
  extend ActiveSupport::Concern

  included do
    scope :alphabetically, -> { order(name: :asc) }
    scope :newest, -> { order created_at: :desc }
    scope :oldest, -> { order created_at: :asc }
    scope :recently_edited, -> { order updated_at: :desc }
  end
end
