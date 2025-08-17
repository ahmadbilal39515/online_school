class Surveys::ReviewStatusesController < ApplicationController
  def create
    @survey = survey
    @survey.update_status(survey_params: survey_params.except(:quality_scoring_task), quality_scoring_params: survey_params[:quality_scoring_task])
    redirect_back fallback_location: current_studio_root_path, notice: "Results reviewed successfully."
  end

  private

    def survey
      @_survey ||= current_studio.challenges.find_by(random_id: params[:challenge_id]).challengeable
    end

    def survey_params
      params.require(:survey_task).permit(:closed_at, :results_reviewed_at, quality_scoring_task: [:closed_at])
    end
end
