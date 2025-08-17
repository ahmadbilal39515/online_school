class Tracking::BadgeTasksController < TrackingController
  before_action :set_badge_task, only: [:update]

  def create
    @badge_task = milestone.badge_tasks.build(badge_task_params.merge({ milestone_id: milestone.id }))
    if current_studio.create_challenge @badge_task, challenge_params.merge({ parent: milestone })
      redirect_back fallback_location: current_studio_root_path, notice: "Challenge added successfully"
    end
  end

  def update
    current_studio.update_challenge @badge_task, badge_task_params, challenge_params
    redirect_to school_studio_tracking_challenge_path(current_school, current_studio, @badge_task)
  end

  private

    def set_badge_task
      challenge = Challenge.find_by(random_id: params[:id])

      unless Flipper.enabled?(:launch_module, challenge&.school)
        challenge = current_studio.challenges.find_by(random_id: params[:id])
      end

      @badge_task = challenge&.challengeable

      raise ActiveRecord::RecordNotFound, "BadgeTask not found" unless @badge_task
    end

    def form_params
      params.require(:badge_task).permit( :name, :description,
        :required, :due_date, :due_date_time, :points_instructions, :points_target,
        :status, :badge, :can_have_custom_due_dates, :is_rateable, :guide_notes, :mentor_notes,
        :can_have_points_claimed, :number_of_peer_approvals_required,
        :has_soft_deadline, :quick_link, :can_have_submission_content
      )
    end

    def badge_task_params
      form_params.slice(:name, :description, :points_instructions, :points_target)
    end

    def challenge_params
      base = form_params.slice(
        :required, :status, :can_have_custom_due_dates, :can_have_points_claimed,
        :is_rateable, :guide_notes, :mentor_notes, :number_of_peer_approvals_required,
        :has_soft_deadline, :quick_link, :can_have_submission_content
      ).merge(
        creator: current_user,
        due_date: due_date
      )

      if Flipper.enabled?(:launch_module, current_school) && params[:dueDateRadios] == "auto_schedule"
        base[:scheduled_day] = schedule_day_param
      else
        base[:scheduled_day] = nil
      end

      base
    end

    def due_date
      if form_params[:due_date]
        return nil if form_params[:due_date] == ""
        DueDateParser.new(form_params).parse
      end
    end

    def badge
      @_badge ||= current_studio.badges.find_by(id: form_params[:badge])
    end

    def milestone
      badge.milestones.active.last || badge.milestones.create(name: "First Milestone")
    end

    def schedule_day_param
      params.dig(:challenge, :scheduled_day) if params[:challenge].present?
    end
end