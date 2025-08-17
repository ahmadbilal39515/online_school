class Surveys::Reports::SumQualityScoresController < ApplicationController
  def show
    @report = SurveyStudioReport.new(studio: current_studio, survey: survey)
  end

  private

    def survey
      @_survey = current_studio.challenges.find_by(random_id: params[:challenge_id]).challengeable
    end
end
