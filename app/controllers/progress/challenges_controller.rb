class Progress::ChallengesController < ApplicationController
  def show
    @challenge_facade = ChallengeFacade.new(challenge, user)
    authorize! :show, @challenge_facade
    render "progress/challenges/#{ challenge.show_template }"
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def challenge
      @_challenge = Challenge.find_by(random_id: params[:id])
    end
end
