class Tracking::OneOffTasksController < TrackingController
  before_action :set_task, only: [:update]

  def create
    @task = new_task

    if current_studio.create_challenge @task, challenge_params
      redirect_back fallback_location: current_studio_root_path, notice: "Challenge added successfully"
    end
  end

  def update
    current_studio.update_challenge @task, task_params, challenge_params
    redirect_to school_studio_tracking_challenge_path(current_school, current_studio, @task)
  end

  private

    def set_task
      challenge = Challenge.find_by(random_id: params[:id])
      @task = challenge.challengeable
    end

    def due_date
      if form_params[:due_date]
        return nil if form_params[:due_date] == ""
        DueDateParser.new(form_params).parse
      end
    end

    def form_params
      params.require(:one_off_task).permit(:due_date, :due_date_time, :category_id, :name,
        :description, :time_field, :date_field, :required,
        :can_have_points_claimed, :points_target, :points_instructions,
        :status, :is_rateable, :guide_notes, :mentor_notes,
        :number_of_peer_approvals_required, :has_soft_deadline, :quick_link, 
        :can_have_submission_content)
    end

    def task_params
      form_params.slice(:name, :description, :category_id, :points_target, :points_instructions)
    end

    def challenge_params
      form_params.slice(:required, :status, :is_rateable, :guide_notes, :mentor_notes, :can_have_points_claimed, :number_of_peer_approvals_required, 
                        :has_soft_deadline, :quick_link, :can_have_submission_content).merge({
        creator: current_user, due_date: due_date,
      })
    end

    def new_task
      OneOffTask.new task_params.merge({ can_be_completed_by: can_be_completed_by })
    end

    def can_be_completed_by
      current_user.admin_role? ? "studio" : "creator"
    end
end
