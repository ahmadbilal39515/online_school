module ChallengeCardsHelper
  def badge_challenge_not_in_badge_plan? challenge
    current_studio.uses_badge_planning && @tracker && challenge.type == 'BadgeTask' && !@tracker.enrolled_in_badge?(challenge.badge)
  end
end
