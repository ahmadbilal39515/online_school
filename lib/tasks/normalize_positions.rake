# frozen_string_literal: true

namespace :positions do
  desc 'Normalize all milestone challenge positions to start from 1'
  task normalize_all: :environment do
    Rails.logger.debug 'Starting position normalization for all milestones...'

    total_milestones = Milestone.count
    normalized_count = 0

    Milestone.find_each do |milestone|
      positions = milestone.milestone_challenge_positions.ordered

      # Skip if already normalized (positions match expected sequence)
      expected_positions = (1..positions.count).to_a
      actual_positions = positions.pluck(:position)

      unless actual_positions == expected_positions
        Rails.logger.debug { "Normalizing positions for milestone #{milestone.id} (#{milestone.name})" }
        Rails.logger.debug { "  Before: #{actual_positions}" }

        result = NormalizePositionService.new(milestone).call

        if result.success?
          Rails.logger.debug { "  After:  #{result.data[:positions]}" }
          normalized_count += 1
        else
          Rails.logger.debug { "  Error: #{result.data[:error]}" }
        end
      end
    end

    Rails.logger.debug do
      "Position normalization completed. Normalized #{normalized_count} milestones out of #{total_milestones} total."
    end
  end

  desc 'Check for position gaps in milestone challenge positions'
  task check_gaps: :environment do
    Rails.logger.debug 'Checking for position gaps in all milestones...'

    milestones_with_gaps = []

    Milestone.find_each do |milestone|
      positions = milestone.milestone_challenge_positions.ordered.pluck(:position)
      expected_positions = (1..positions.count).to_a

      unless positions == expected_positions
        milestones_with_gaps << {
          milestone_id: milestone.id,
          milestone_name: milestone.name,
          actual_positions: positions,
          expected_positions: expected_positions
        }
      end
    end

    if milestones_with_gaps.any?
      Rails.logger.debug { "Found #{milestones_with_gaps.count} milestones with position gaps:" }
      milestones_with_gaps.each do |data|
        Rails.logger.debug { "  Milestone #{data[:milestone_id]} (#{data[:milestone_name]})" }
        Rails.logger.debug { "    Actual:   #{data[:actual_positions]}" }
        Rails.logger.debug { "    Expected: #{data[:expected_positions]}" }
      end
      Rails.logger.debug "\nRun 'rails positions:normalize_all' to fix these gaps."
    else
      Rails.logger.debug 'No position gaps found. All milestones have properly sequenced positions.'
    end
  end
end
