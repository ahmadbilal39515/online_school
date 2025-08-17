class SubmissionsController < ApplicationController
  before_action :set_submission, only: :update

  def create
    @submission = challenge.submissions.build(submission_params.merge({ user: current_user }))

    if @submission.save
      respond_to do |format|
        format.js { render "#{@submission.challenge_type.underscore}_create" }
      end
    end
  end

  def edit
    @submission = Submission.find(params[:id])

    respond_to do |format|
      format.js { render "#{@submission.challenge_type.underscore}_edit" }
    end
  end

  def update
    @submission.update!(submission_params)

    respond_to do |format|
      format.js { render "#{@submission.challenge_type.underscore}_update" }
    end
  end

  private

    def challenge
      @_challenge ||= Challenge.find_by(random_id: params[:challenge_id])
    end

    def submission_params
      params.require(:submission).permit(
        :title, :content, :opt_out
      )
    end

    def set_submission
      @submission = Submission.find(params[:id])
    end
end
