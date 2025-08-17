class Submissions::UndoController < ApplicationController
  def create
    submission.undo
    redirect_back fallback_location: current_studio_root_path
  end

  private

    def submission
      @_submission ||= Submission.find_by(id: params[:submission_id])
    end
end
