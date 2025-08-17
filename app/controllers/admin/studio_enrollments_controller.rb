class Admin::StudioEnrollmentsController < AdminController
  before_action :set_studio_enrollment, only: [:edit, :update, :destroy]
  before_action :set_school_for_create, only: [:index, :create]

  def index
    @user = user
  end

  def create
    @studio_enrollment = school_enrollment.studio_enrollments.build(studio_enrollment_params)
    @studio_enrollment.save!
  end

  def edit
  end

  def update
    @studio_enrollment.update(studio_enrollment_params)
  end

  def destroy
    @studio_enrollment.destroy
  end

  private

    def set_school_for_create
      @school_for_create = if params[:school_for_create_id].present?
        School.find_by(id: params[:school_for_create_id])
      else
        current_school
      end
    end

    def set_studio_enrollment
      @studio_enrollment = StudioEnrollment.find(params[:id])
    end

    def user
      @_user ||= User.find_by(random_id: params[:user_id])
    end

    def school_enrollment
      @_school_enrollment ||= SchoolEnrollment.find_by(user: user, school: @school_for_create)
    end

    def studio_enrollment_params
      params.require(:studio_enrollment).permit(:studio_id, :start_date, :end_date)
    end
end
