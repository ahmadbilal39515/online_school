class Admin::UsersController < AdminController
  include SearchSortPaginate
  before_action :set_and_authorize_user, only: [:show, :edit, :update, :destroy]

  def index
    respond_to do |format|
      format.html
      format.json do
        load_users

        render json: {
          rows: render_to_string(partial: "user_row", collection: @users, as: :user, formats: [:html]),
          total: @total_count
        }
      end
    end
  end

  def show
  end

  def new
    @user = User.new
  end

  def create
    authorize_role_assignment
    if create_user!
      redirect_to school_studio_admin_user_accesses_path(current_school, current_studio, @user, school_for_create_id: school_for_create.id)
    else
      render "new"
    end
  end

  def edit
  end

  def update
    authorize_role_assignment if params[:user][:role]

    if @user.update(user_params)
      update_school_enrollment_role if params[:user][:role].present?
      @user.update_email_in_auth0 if user_params[:email].present?
      
      redirect_to [current_school, current_studio, :admin, :users], notice: "User updated successfully"
    else
      render "edit"
    end
  end

  def destroy
    if @user.archived?
      @user.unarchive
      redirect_back(fallback_location: school_studio_admin_users_path(current_school, current_studio, archived: true), notice: "User unarchived successfully")
    else
      @user.archive
      redirect_back(fallback_location: [current_school, current_studio, :admin, :users], notice: "User archived successfully")
    end
  end

  private
    def update_school_enrollment_role
      enrollment = @user.school_enrollments.find_by(school_id: school_for_create.id)
      if enrollment
        enrollment.update(role: params[:user][:role])
      end
    end

    def set_and_authorize_user
      @user = User.unscoped.find_by(random_id: params[:id])
      authorize! :update, @user
    end

    def user_params
      params.require(:user).permit(:first_name,
        :last_name, :email, :avatar, :notes, :birth_date,:set_manual_password,
        :can_edit_history, :temporary_password, :school_id_for_create, :role
      )
    end

    def create_user!
      if @user = User.find_by(email: user_params[:email])
        SchoolEnrollment.create!(user: @user, school: school_for_create, role: user_params[:role])
      else
        @user = User.new(user_params)
        @user.create_and_add_to_auth0(school: school_for_create, password: user_params[:temporary_password], role: user_params[:role])
      end
    end

    def school_for_create
      ( user_params[:school_id_for_create] && School.find(user_params[:school_id_for_create]) ) ||
      current_school
    end

    def authorize_role_assignment
      raise CanCan::AccessDenied unless params[:user][:role].in? available_role_assignments(current_user).map(&:last)
    end

    def load_users
      if params[:context] == "school"
        @users = current_school.users.includes(:access_and_use_agreement)
      else
        @users = current_studio.users.includes(:access_and_use_agreement)
      end

      if params[:archived] == "true"
        @users = @users.archived
      else
        @users = @users.active
      end

      @users = User.with_school_display_attributes(@users, current_school)
      @users = apply_search(@users) if has_search_params?
      if sort_params[:sort].present?
        @users = apply_sort(@users.to_a)
      else
        # @users = @users.alphabetically
      end

      @total_count = @users.is_a?(Array) ? @users.size : @users.unscope(:select).count
      @users = paginate(@users)
    end
end
