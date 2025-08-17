class Admin::SchoolsController < AdminController
  before_action :set_and_authorize_school, only: [:edit, :update, :destroy]

  def show
    redirect_to school_progress_users_path(current_school)
  end

  def index
    if params[:archived].present?
      @schools = accessible_schools(include_archived: true).archived
    else
      @schools = accessible_schools
    end
  end

  def new
    @school = School.new
    authorize! :create, @school
  end

  def create
    @school = School.new(school_params)
    authorize! :create, @school
    if @school.set_up_new_school(school_admin_params: school_admin_params)
      redirect_to [current_school, current_studio, :admin, :schools]
    else
      render "new"
    end
  end

  def edit
  end

  def update
    @school.update(school_params)
    redirect_to [:edit, current_school, current_studio, :admin, @school], notice: "School updated successfully"
  end

  def destroy
    if @school.archived?
      @school.unarchive
      redirect_to school_studio_admin_schools_path(current_school, current_studio, archived: true), notice: "School unarchived successfully"
    else
      @school.archive
      redirect_to school_studio_admin_schools_path(current_school, current_studio), notice: "School archived successfully"
    end
  end

  private

    def set_and_authorize_school
      @school = School.unscoped.find_by(random_id: params[:id])
      authorize! :update, @school
    end

    def school_params
      params.require(:school).permit(
        :name, :logo, :city, :region, :zip, :country, :time_zone,
        :attendee_singular, :attendee_plural, 
        :global_network, 
        auto_global_roles: []
      )
    end

    def school_admin_params
      params.require(:school_admin).permit(:first_name, :last_name, :email)
    end
end
