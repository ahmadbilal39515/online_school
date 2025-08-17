class Admin::StudiosController < AdminController
  before_action :set_studio, only: [:edit, :update, :destroy]

  def index
    if params[:archived].present?
      @studios = current_school.studios.alphabetically.archived
    else
      @studios = current_school.studios.alphabetically.active
    end
  end

  def new
    @studio = Studio.new(school: current_school)
  end

  def create
    if source_studio_for_create
        CloneStudioJob.perform_later(source_studio: source_studio_for_create, target_school: current_school, name: studio_params[:name], start_date: studio_params[:start_date])
        redirect_to [current_school, :waiting]
      else
        @studio = Studio.create!(studio_params)
        redirect_to [current_school, @studio, :directories, :studio]
      end
  end

  def edit
  end

  def update
    @studio.update(studio_params)
    redirect_to [current_school, current_studio, :admin, :studios], notice: "Studio updated successfully"
  end

  def destroy
    if @studio.archived?
      @studio.unarchive
      redirect_to school_studio_admin_studios_path(current_school, current_studio, archived: true), notice: "Studio unarchived successfully"
    else
      @studio.archive
      redirect_to school_studio_admin_studios_path(current_school, current_studio), notice: "Studio archived successfully"
    end
  end

  private

    def set_studio
      @studio = Studio.unscoped.find_by(random_id: params[:id])
    end

    def studio_params
      params.require(:studio).permit(:name, :school_id,
        :weekly_tracker, :uses_badges, :uses_badge_planning, :uses_time_based_badge_plans,
        :uses_badge_plan_big_tiles,
        :uses_eagle_bucks, :uses_post_board, :uses_challenge_points,
        :uses_tracker_notes,
        :uses_calendar, :can_students_create_challenges,
        :uses_360_surveys,
        :uses_mentors_module,
        :mentor_intro_video,
        :uses_comments,
        :where_can_students_comment,
        :can_students_post_on_post_boards,
        :use_ratings_by_default,
        :custom_name_for_eagle_bucks,
        :is_excluded_from_directory,
        :studio_source_id_for_create,
        :should_show_next_up_in_weekly_tracker,
        :start_date,
        :can_be_used_as_template,
        :description,
        :intro_video,
        :studio_type,
        weekly_tracker_days_of_the_week: [],
        hidden_from_mentors_category_ids: [],
        council_member_ids: []
      )
    end

    def source_studio_for_create
      studio_params[:studio_source_id_for_create] && Studio.find_by(id: studio_params[:studio_source_id_for_create])
    end
end
