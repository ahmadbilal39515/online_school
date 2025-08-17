class Tracking::ChallengeCopiesController < TrackingController
  before_action :set_challenge, only: [:new]

  def new
  end

  def create
    challenge.cloner_class.new(
      studio: current_studio,
      challenge: challenge,
      challenge_attributes: {
        due_date: due_date,
        creator_id: current_user.id
      },
      challengeable_attributes: { name: name },
      copy_challenge: true
    ).clone

    redirect_to (alternate_redirect.presence || [current_school, current_studio, :tracking, :tracker, :weekly, date: challenge.due_date]), notice: "Challenge copied successfully"
  end

  private

    def set_challenge
      @challenge = challenge
    end

    def challenge
      Challenge.find_by(random_id: params[:challenge_id])
    end

    def copy_params
      params.require(:challenge).permit(:name, :due_date, :due_date_time, :redirect)
    end

    def due_date
      if copy_params[:due_date]
        return nil if copy_params[:due_date] == ""
        DueDateParser.new(copy_params).parse
      end
    end

    def alternate_redirect
      school_studio_badge_mgmt_badge_path(current_school, current_studio, challenge.badge, anchor: challenge.milestone) if copy_params[:redirect].present? && copy_params[:redirect] == "badge"
    end

    def name
      copy_params[:name] || challenge.name
    end
end
