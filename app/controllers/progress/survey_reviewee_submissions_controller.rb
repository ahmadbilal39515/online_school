class Progress::SurveyRevieweeSubmissionsController < ApplicationController
  before_action :set_reviewee_submission, only: [:edit, :update]

  def create
    @reviewee_submission = survey_task.reviewee_submissions.build(reviewee_submission_params.merge({ reviewer: current_user }))
    @reviewee_submission.save!
    redirect_back fallback_location: current_studio_root_path, notice: "Review added successfully"
  end

  def edit
    respond_to do |format|
      format.js { render "progress/challenges/surveys/reviewee_submissions/edit" }
    end
  end

  def update
    @reviewee_submission.update(reviewee_submission_params)
    redirect_back fallback_location: current_studio_root_path, notice: "Review added successfully"
  end

  private

    def set_reviewee_submission
      @reviewee_submission = survey_task.reviewee_submissions.find(params[:id])
    end

    def survey_task
      @_survey_task ||= Challenge.find_by(random_id: params[:survey_task_id]).challengeable
    end

    def reviewee_submission_params
      params.require(:survey_reviewee_submission).permit(:reviewee_id,
        answers_attributes: [:id, :survey_question_id, :rating, :comment, :_destroy]
      )
    end
end
