class BadgeMgmt::LaunchesController < BadgeMgmtController
  include Sortable
  before_action :set_launch, only: [:edit, :update, :destroy]

  def create
    @launch = milestone.launches.build(launch_params(form_params, milestone))
    update_launch_associations

    if @launch.valid?
      if current_studio.create_challenge(@launch, challenge_params.merge({ parent: milestone }))
        redirect_back fallback_location: current_studio_root_path, notice: "Launch added successfully"
      else
        render :new
      end
    else
      render :new, alert: "There was an error creating the launch"
    end
  end

  def edit
  end

  def update
    update_launch_associations
    current_studio.update_challenge(@launch, launch_params(form_params, milestone), challenge_params)
  end

  def destroy
    if @launch.archived?
      @launch.unarchive
    else
      @launch.archive
    end
  end

  private

  def badge
    @_badge ||= current_studio.badges.find_by(random_id: params[:badge_id])
  end

  def milestone
    return nil unless badge

    milestone_id = form_params[:milestone_id].presence || params[:milestone_id]
    badge.milestones.find_by(id: milestone_id)
  end

  def update_launch_associations

    tags = params[:launch][:tags] || []  # Default to an empty array if nil
    new_tags = @launch.update_tags(tags)
    params[:launch][:tags] = new_tags

    @launch.update_intent(:raise, params[:launch][:raise_intent])
    @launch.update_intent(:inspire, params[:launch][:inspire_intent])
  end

  def set_launch
    challenge = current_studio.challenges.find_by(random_id: params[:id])
    @launch = challenge.challengeable
  end

  def form_params
    params.require(:launch).permit(
      :name, :can_have_custom_due_dates, :due_date, :due_date_time,
      :required, :status, :is_rateable, :number_of_peer_approvals_required, :description,
      :can_have_points_claimed, :points_target, :points_instructions,
      :guide_notes, :has_soft_deadline, :can_have_submission_content,
      :quick_link, :category_id, :raise_intent, :inspire_intent,:milestone_id, :position, :scheduled_day, :mentor_notes, tags: []
    )
  end

  def launch_params(form_params, milestone)
    l_params = form_params.slice(
      :name, :description, :points_instructions, :points_target, :position, :category_id
    )
    l_params[:tag_ids] = form_params[:tags].reject { |id| id.to_i == 0 } if form_params[:tags].present?
    l_params[:milestone_id] = milestone.id if milestone.present?

    if form_params[:raise_intent].present?
      l_params[:raise_intent] = SpeechIntent.find_or_create_by(intentable_type: "Launch", intent_type: "raise")
    end

    if form_params[:inspire_intent].present?
      l_params[:inspire_intent] = SpeechIntent.find_or_create_by(intentable_type: "Launch", intent_type: "inspire")
    end

    l_params
  end

  def challenge_params
    c_params = form_params.slice(
      :required, :status, :can_have_custom_due_dates, :can_have_points_claimed,
      :is_rateable, :guide_notes, :mentor_notes, :number_of_peer_approvals_required,
      :has_soft_deadline, :quick_link, :can_have_submission_content
    )

    c_params[:due_date] = due_date if form_params[:due_date].present?
    c_params[:parent] = milestone if milestone.present?
    c_params[:scheduled_day] = params.dig(:challenge, :scheduled_day) if params[:challenge].present?

    if params[:dueDateRadios] == "auto_schedule"
      c_params[:scheduled_day] = params.dig(:challenge, :scheduled_day)
    else
      c_params[:scheduled_day] = nil
    end

    c_params
  end

  def due_date
    if form_params[:due_date]
      return nil if form_params[:due_date] == ""
      DueDateParser.new(form_params).parse
    end
  end
end