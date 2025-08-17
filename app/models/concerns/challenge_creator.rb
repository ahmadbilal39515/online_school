module ChallengeCreator
  extend ActiveSupport::Concern

  included do
    has_many :challenges
  end

  def create_challenge challengeable, challenge_params
    Challenge.transaction do
      challenge = Challenge.new(challenge_params.merge({ studio: self, school: school, challengeable: challengeable }))
      challenge.randomize_id
      challengeable.save! && challenge.save! && challenge
    end
  end

  def update_challenge challengeable, challengeable_params, challenge_params
    Challenge.transaction do
      challengeable.update!(challengeable_params)
      challengeable.challenge.update!(challenge_params)
    end
  end
end
