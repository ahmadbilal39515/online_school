module Cloneable
  extend ActiveSupport::Concern

  included do
    belongs_to :clone_source, class_name: name, optional: true
    has_many :clones, class_name: name, foreign_key: "clone_source_id"
  end
end
