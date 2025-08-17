class Surveys::ChallengesController < ApplicationController
  before_action :set_survey, only: [:show]

  def index
    @surveys = current_studio.survey_tasks.includes(:challenge, :quality_scoring_task).active_and_draft.by_due_date
  end

  def show
  end

  private

    def set_survey
      @survey = current_studio.challenges.find_by(random_id: params[:id]).challengeable
    end
end
