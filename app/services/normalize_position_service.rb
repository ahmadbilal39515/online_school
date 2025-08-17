class NormalizePositionService < ApplicationService
  attr_accessor :milestone

  def initialize(milestone)
    @milestone = milestone
  end

  def call
    normalize_positions
    build_success_result
  rescue StandardError => e
    build_error_result(e)
  end

  private
    def normalize_positions
      positions = milestone.milestone_challenge_positions.ordered

      MilestoneChallengePosition.transaction do
        positions.each_with_index do |position_record, index|
          expected_position = index + 1
          if position_record.position != expected_position
            # Use update_column to bypass acts_as_list callbacks
            position_record.update_column(:position, expected_position)
          end
        end
      end
    end

    def build_success_result
      Result.new(
        {
          message: "Positions normalized successfully",
          positions: milestone.milestone_challenge_positions.ordered.pluck(:position)
        },
        status: :ok
      )
    end

    def build_error_result(error)
      Result.new({ error: error.message }, status: :unprocessable_entity)
    end
end
