class Progress::SubmissionsController < ApplicationController
  before_action :set_submission, only: [:edit, :update, :destroy]

  def create
    @submission = challenge.submissions.build(submission_params.merge({ user: user }))
    if @submission.save
      respond_to do |format|
        format.html { redirect_back fallback_location: current_studio_root_path }
        format.js   # will render create.js.erb
      end
    else
      flash[:error] = "Submission could not be created."
    end
  end

  def edit
    authorize! :update, @submission
  end

  def update
    authorize! :update, @submission
    @submission.update!(submission_params)
  end

  def destroy
    authorize! :destroy, @submission
    @submission.destroy
    redirect_to [current_school, current_studio, :progress, @submission.user, @submission.challenge]
  end

  private

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def challenge
      @_challenge = Challenge.find_by(random_id: params[:challenge_id])
    end

    def set_submission
      @submission = Submission.find(params[:id])
    end

    def submission_params
      params.require(:submission).permit(:content, :points_earned, :opt_out)
    end
end
