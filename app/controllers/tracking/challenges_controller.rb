class Tracking::ChallengesController < TrackingController
  def show
    @challenge_facade = ChallengeFacade.new(challenge, nil, current_studio)
  end

  def edit
    @challenge = challenge
  end

  private

    def challenge
      @_challenge ||= Challenge.find_by(random_id: params[:id])
    end
end
