module Versionable
  extend ActiveSupport::Concern

  included do
    attr_accessor :is_version

    after_update :save_version, if: :is_versionable?

    has_many :versions, -> { newest }, as: :item, dependent: :destroy
  end

  def edited?
    created_at != updated_at
  end

  private

    def is_versionable?
      previous_changes.present? && should_create_version_for_type?
    end

    def save_version
      versions.create(item: self, object_attributes: object_attributes_before_save,
        object_from: get_object_from,
        event: get_version_event, user: Current.user)
    end

    def should_create_version_for_type?
      true
    end

    def object_attributes_before_save
      attributes.merge(changed_attributes_before_save)
    end

    def changed_attributes_before_save
      previous_changes.transform_values(&:first)
    end

    def get_version_event
      if object_attributes_before_save["created_at"] == object_attributes_before_save["updated_at"]
        "create"
      else
        "update"
      end
    end

    def get_object_from
      object_attributes_before_save["updated_at"]
    end
end
