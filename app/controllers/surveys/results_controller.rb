class Surveys::ResultsController < ApplicationController
  def show
    @challenge_facade = ChallengeFacade.new(challenge, user)
    authorize! :show, @challenge_facade
  end

  private

    def challenge
      @_survey ||= current_studio.challenges.find_by(random_id: params[:challenge_id])
    end

    def user
      @_user ||= current_school.users.find_by(random_id: params[:id])
    end
end
