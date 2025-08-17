module Sortable
  extend ActiveSupport::Concern

  included do
    def badge
      milestone&.badge
    end

    def ordered_items
      @ordered_items ||= begin
        return [] unless badge

        badge.milestones.flat_map do |milestone|
          milestone.ordered_challengeable.select(&:published?)
        end
      end
    end

    def position_in_collection
      ordered_items.index(self)
    end

    def prev_item
      index = position_in_collection
      return nil if index.nil? || index.zero?

      ordered_items[index - 1]
    end

    def next_item
      index = position_in_collection
      return nil if index.nil? || index >= ordered_items.size - 1

      ordered_items[index + 1]
    end
  end

  def add_position_record
    MilestoneChallengePosition.create!(
      milestone: milestone,
      challengeable: self,
      position: milestone.milestone_challenge_positions.ordered.last&.position.to_i + 1
    )
  end
end
