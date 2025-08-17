class Tracking::MentorMessageTasksController < TrackingController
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
      params.require(:mentor_message_task).permit(:name, :message_title, :due_date, :due_date_time,
        :description, :time_field, :date_field, :required,
        :can_have_points_claimed, :points_target, :points_instructions,
        :status, :guide_notes, :mentor_notes, :has_soft_deadline)
    end

    def task_params
      form_params.slice(:name, :description, :message_title, :points_target, :points_instructions)
    end

    def challenge_params
      form_params.slice(:required, :status, :guide_notes, :mentor_notes, :can_have_points_claimed, :has_soft_deadline).merge({
        creator: current_user, due_date: due_date,
      })
    end

    def new_task
      MentorMessageTask.new task_params
    end
end
