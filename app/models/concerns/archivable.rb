module Archivable
  extend ActiveSupport::Concern

  included do
    # default_scope { where(archived_at: nil) }
    scope :archived, -> { where.not(archived_at: nil) }
    scope :active, -> { where(archived_at: nil) }
  end

  def active?
    archived_at.nil?
  end

  def archived?
    archived_at.present?
  end

  def archive
    update_attribute(:archived_at, Time.current)
  end

  def unarchive
    update_attribute(:archived_at, nil)
  end
end
