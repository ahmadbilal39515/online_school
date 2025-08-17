class Surveys::SubmissionsController < ApplicationController
  def create
    @submission = survey_challenge.submissions.build(submission_params.merge({ user: current_user }))
    @submission.save!
    survey.reviewee_submissions_by_reviewer(current_user).update_all(submission_id: @submission.id)
    redirect_back fallback_location: current_studio_root_path
  end

  private

    def survey
      @_survey ||= survey_challenge.challengeable
    end

    def survey_challenge
      @_challenge ||= current_studio.challenges.find_by(random_id: params[:challenge_id])
    end

    def submission_params
      params.require(:submission).permit(:content, :points_earned, :opt_out)
    end
end
