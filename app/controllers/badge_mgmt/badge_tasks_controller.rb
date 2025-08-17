class BadgeMgmt::BadgeTasksController < BadgeMgmtController
  include Sortable
  before_action :set_badge_task, only: [:edit, :update, :destroy]

  def create
    @badge_task = milestone.badge_tasks.build(badge_task_params)
    current_studio.create_challenge @badge_task, challenge_params.merge({ creator: current_user })
  end

  def edit
  end

  def update
    current_studio.update_challenge @badge_task, badge_task_params, challenge_params
  end

  def destroy
    if @badge_task.archived?
      @badge_task.unarchive
    else
      @badge_task.archive
    end
  end

  private

    def badge
      @_badge ||= current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def milestone
      milestone_id = form_params[:milestone_id].presence || params[:milestone_id]
      badge.milestones.find_by(id: milestone_id)
    end

    def set_badge_task
      challenge = Challenge.find_by(random_id: params[:id])

      unless Flipper.enabled?(:launch_module, challenge&.school)
        challenge = current_studio.challenges.find_by(random_id: params[:id])
      end

      @badge_task = challenge&.challengeable
    end

    def form_params
      params.require(:badge_task).permit( :name, :description,
        :required, :due_date, :due_date_time, :points_instructions, :points_target, :position,
        :milestone_id, :status, :can_have_custom_due_dates, :can_have_points_claimed,
        :is_rateable, :guide_notes, :mentor_notes, :number_of_peer_approvals_required, :has_soft_deadline,
        :quick_link, :can_have_submission_content
      )
    end

    def badge_task_params
      b_params = form_params.slice(:name, :description, :points_instructions, :points_target, :position)
      b_params = b_params.merge({ milestone_id: milestone.id }) if milestone.present?
    end

    def challenge_params
      c_params = form_params.slice(
        :required, :status, :can_have_custom_due_dates, :can_have_points_claimed,
        :is_rateable, :guide_notes, :mentor_notes, :number_of_peer_approvals_required,
        :has_soft_deadline, :quick_link, :can_have_submission_content
      )

      c_params[:due_date] = due_date if form_params[:due_date]
      c_params[:parent] = milestone if milestone.present?

      if params[:dueDateRadios] == "auto_schedule"
        # Schedule only if "auto_schedule" is selected
        scheduled_day = params.dig(:challenge, :scheduled_day)
        c_params[:scheduled_day] = scheduled_day.to_i unless scheduled_day.blank?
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

    def schedule_day_param
      if params[:challenge].present? && params.dig(:challenge, :scheduled_day).present?
        { scheduled_day: params.dig(:challenge, :scheduled_day) }
      else
        {scheduled_day: nil}
      end
    end
end
