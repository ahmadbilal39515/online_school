class Tracking::StatusesController < TrackingController
  before_action :set_challenge, only: :create

  def create
    update_status(@challenge)
    respond_to do |format|
      format.html { special_redirect(@challenge) }
      format.js {
        render "archived" and return if @challenge.archived?
        render "badge_create" and return if params[:partial] == "badge"
        render "wt_create"
      }
    end
  end

  private

    def set_challenge
      @challenge = Challenge.find_by(random_id: params[:challenge_id])
    end

    def challenge_params
      params.require(:challenge).permit(:status)
    end

    def update_status challenge
      return challenge.archive if challenge_params[:status] == "archived"
      return challenge.publish if challenge_params[:status] == "published"
      return challenge.set_to_draft if challenge_params[:status] == "draft"
    end

    def special_redirect challenge
      return redirect_to [current_school, current_studio, :progress, challenge.creator, :tracker, :weekly, date: challenge.due_date] if params[:redirect] && params[:redirect] == "creator_weekly_tracker"
      redirect_back fallback_location: current_studio_root_path
    end
end
