# frozen_string_literal: true

class ClearBadgeScheduleService < ApplicationService
  attr_reader :badge

  def initialize(badge)
    @badge = badge
  end

  def call
    Badge.transaction do
      clear_badge_schedule!
      clear_challenge_due_dates!
    end

    Result.new({ success_message: "Badge rescheduled successfully" }, status: :ok)
  rescue ActiveRecord::RecordInvalid => e
    Result.new({ error_message: "Failed to clear schedule: #{e.record.class.name} #{e.record.errors.full_messages.to_sentence}" }, status: :unprocessable_entity)
  rescue StandardError => e
    Result.new({ error_message: "Unexpected error: #{e.message}" }, status: :internal_server_error)
  end

  private

  def clear_badge_schedule!
    badge.update!(
      delivery_days: [],
      close_auto_schedule_start_date: nil,
      launch_auto_schedule_start_date: nil,
      challenge_auto_schedule_start_date: nil
    )
  end

  def clear_challenge_due_dates!
    badge.milestones.active.includes(challenges: :challengeable).find_each do |milestone|
      clear_due_dates_for(milestone.active_and_draft_badge_tasks)
      clear_due_dates_for(milestone.active_and_draft_launches)
      clear_due_dates_for(milestone.active_and_draft_closes)
    end
  end

  def clear_due_dates_for(challengeables)
    challengeables.each do |item|
      next unless reset_due_date?(item)

      item.challenge.update!(due_date: nil)
    end
  end

  def reset_due_date?(challengeable)
    challengeable.can_have_custom_due_dates ||
      challengeable.not_yet_scheduled? ||
      challengeable.challenge.scheduled_day.present?
  end
end
