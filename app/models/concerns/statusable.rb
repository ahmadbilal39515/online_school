module Statusable
  extend ActiveSupport::Concern

  included do
    STATUSES ||= ["draft", "published", "archived", "trash"]
    STATUSES_FOR_CREATE ||= ["draft", "published"]
    validates :status, inclusion: { in: STATUSES }

    scope :draft, -> { where status: "draft" }
    scope :published, -> { where status: "published" }
    scope :archived, -> { where status: "archived" }
    scope :trash, -> { where status: "trash" }
    scope :published_and_draft, -> { where status: ["published", "draft"] }
    scope :published_and_archived, -> { where status: ["published", "archived"] }

    singleton_class.send(:alias_method, :active, :published)
    singleton_class.send(:alias_method, :active_and_draft, :published_and_draft)
    alias_method :active?, :published?
  end

  def published?
    status == "published"
  end

  def draft?
    status == "draft"
  end

  def archived?
    status == "archived"
  end

  def trash?
    status == "trash"
  end

  def publish
    update(status: "published", status_changed_at: Time.current)
  end

  def set_to_draft
    update(status: "draft", status_changed_at: Time.current)
  end

  def archive
    local_archive_procedures
    update(status: "archived", status_changed_at: Time.current)
  end

  def unarchive
    update(status: "published", status_changed_at: Time.current)
  end

  def trash
    update(status: "trash", status_changed_at: Time.current)
  end

  def local_archive_procedures
    nil
  end
end
