class Version < ApplicationRecord
  include RandomId

  belongs_to :item, polymorphic: true
  belongs_to :user, optional: true

  validates :object_attributes, presence: true

  delegate :first_name, to: :user, prefix: true, allow_nil: true

  scope :newest, -> { order object_from: :desc }
  scope :oldest, -> { order object_from: :asc }

  def resurrect
    item.class.new object_attributes.merge({ is_version: true })
  end

  private

    def random_id_pattern
      SecureRandom.uuid
    end
end
