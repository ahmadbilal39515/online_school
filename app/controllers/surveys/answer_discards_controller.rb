class Surveys::AnswerDiscardsController < ApplicationController
  before_action :set_answer

  def new
    respond_to do |format|
      format.js { render "surveys/answers/new_discard" }
    end
  end

  def create
    @answer.update(discarder: current_user, discarded_at: Time.current)
    respond_to do |format|
      format.js { render "surveys/answers/discard" }
    end
  end

  private

    def set_answer
      @answer = SurveyQuestionSubmission.find(params[:survey_answer_id])
    end
end
