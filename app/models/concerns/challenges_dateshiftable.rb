module ChallengesDateshiftable
  extend ActiveSupport::Concern

  included do
    def dateshift_challenges minutes_difference: 0, hours_difference: 0
      challenges.map { |c| c.shift_due_date(minutes_difference: minutes_difference, hours_difference: hours_difference) }
    end
  end
end
