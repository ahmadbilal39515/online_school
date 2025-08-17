module SubmissionForRateable
  extend ActiveSupport::Concern

  included do
    has_one :rating, as: :submission, dependent: :destroy

    def new_rating
      raise NotImplementedError, "#{self.class.name} should have implemented..."
    end

    def parent
      raise NotImplementedError, "#{self.class.name} should have implemented..."
    end

    def can_rate?
      parent_is_rateable? && rating.nil?
    end

    def new_rating
      build_rating(rateable: parent)
    end

    private

      def parent_is_rateable?
        parent.is_rateable
      end
  end
end
