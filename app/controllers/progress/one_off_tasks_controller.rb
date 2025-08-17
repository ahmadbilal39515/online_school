class Progress::OneOffTasksController < ApplicationController
  def create
    @task = new_task
    if current_studio.create_challenge @task, { creator: current_user, due_date: due_date, status: "published" }
      redirect_back fallback_location: current_studio_root_path, notice: "Challenge added successfully"
    end
  end

  def update
    @task.update(task_params.slice(:name, :description, :category_id, :points_target))
    @task.challenge.update(due_date: due_date, status: "published")
    redirect_back fallback_location: current_studio_root_path, notice: "Challenge updated successfully"
  end

  def destroy
    if @task.archived?
      @task.unarchive
      redirect_back fallback_location: current_studio_root_path, notice: "Challenge unarchived successfully"
    else
      @task.archive
      redirect_back fallback_location: current_studio_root_path, notice: "Challenge archived successfully"
    end
  end

  private

    def set_task
      challenge = Challenge.find_by(random_id: params[:id])
      @task = challenge.challengeable
    end

    def due_date
      if task_params[:due_date]
        return nil if task_params[:due_date] == ""
        DueDateParser.new(task_params).parse
      end
    end

    def task_params
      params.require(:one_off_task).permit(:due_date, :due_date_time, :category_id, :name,
        :description, :time_field, :date_field, :points_target)
    end

    def new_task
      OneOffTask.new(task_params.slice(:name, :description, :category_id, :points_target).merge({ can_be_completed_by: can_be_completed_by }))
    end

    def can_be_completed_by
      current_user.admin_role? ? "studio" : "creator"
    end
end
