class Tracking::CalendarsController < TrackingController
  before_action :set_calendar, only: [:edit, :update, :destroy]

  def index
    if params[:archived].present?
      @calendars = current_studio.calendars.archived.newest
    else
      @calendars = current_studio.calendars.active.newest
    end
  end

  def new
    @calendar = current_studio.calendars.build
  end

  def create
    @calendar = current_studio.calendars.build(calendar_params)
    if @calendar.save
      redirect_to [current_school, current_studio, :tracking, :calendars],
        notice: "Calendar added successfully"
    else
      render "new"
    end
  end

  def edit
  end

  def update
    @calendar.update(calendar_params)
    redirect_to [current_school, current_studio, :tracking, :calendars], notice: "Calendar updated successfully"
  end

  def destroy
    if @calendar.archived?
      @calendar.unarchive
      redirect_to [current_school, current_studio, :tracking, :calendars], notice: "Calendar unarchived successfully"
    else
      @calendar.archive
      redirect_to [current_school, current_studio, :tracking, :calendars], notice: "Calendar archived successfully"
    end
  end

  private

    def set_calendar
      @calendar = Calendar.unscoped.find_by(random_id: params[:id])
    end

    def calendar_params
      params.require(:calendar).permit(:start_date, :file)
    end
end
