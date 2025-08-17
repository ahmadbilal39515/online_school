module Rateable
  extend ActiveSupport::Concern

  included do
    has_many :ratings, -> { includes(:user) }, as: :rateable, dependent: :destroy

    delegate :first_name, :name, to: :user, prefix: true

    def avg_rating
      return nil unless ratings.present?
      ratings.map(&:overall).instance_eval { reduce(:+) / size.to_f }.round(1)
    end

    def ratings_comments
      ratings.map { |r| OpenStruct.new(content: r.comment, user: r.user) if r.comment.present? }.compact
    end
  end
end
