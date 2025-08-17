module RerunBadgeScheduler
  extend ActiveSupport::Concern

  included do
    after_commit :rerun_scheduler_if_badge_scheduled, on: [:create, :update]
  end

  def rerun_scheduler_if_badge_scheduled
    return unless challenge&.badge.present?

    badge = challenge.badge

    if badge.launch_auto_schedule_start_date.present? && badge.challenge_auto_schedule_start_date.present? && badge.close_auto_schedule_start_date.present?
      badge.schedule_challenges(
        launch_start_date: badge.launch_auto_schedule_start_date,
        challenge_start_date: badge.challenge_auto_schedule_start_date,
        close_start_date: badge.close_auto_schedule_start_date,
        delivery_days: badge.delivery_days
      )
    end
  end
end
