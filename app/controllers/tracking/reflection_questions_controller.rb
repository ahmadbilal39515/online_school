class Tracking::ReflectionQuestionsController < TrackingController
  before_action :set_reflection, only: [:edit, :update, :destroy]

  def create
    @reflection_question = new_reflection
    if current_studio.create_challenge @reflection_question, challenge_params
      redirect_back fallback_location: current_studio_root_path, notice: "Reflection added successfully"
    end
  end

  def edit
  end

  def update
    current_studio.update_challenge @reflection_question, reflection_params, challenge_params
    redirect_to school_studio_tracking_challenge_path(current_school, current_studio, @reflection_question)
  end

  def destroy
    if @reflection_question.archived?
      @reflection_question.unarchive
      redirect_to [current_school, current_studio, :tracking, :reflections], notice: "Reflection unarchived successfully"
    else
      @reflection_question.archive
      redirect_to [current_school, current_studio, :tracking, :reflections], notice: "Reflection archived successfully"
    end
  end

  private

    def set_reflection
      challenge = Challenge.unscoped.find_by(random_id: params[:id])
      @reflection_question = challenge.challengeable
    end

    def form_params
      params.require(:reflection_question).permit(:due_date, :content)
    end

    def reflection_params
      form_params.slice(:content)
    end

    def challenge_params
      { creator: current_user, due_date: due_date, status: "published", can_have_points_claimed: false, required: true }
    end

    def new_reflection
      ReflectionQuestion.new(reflection_params.slice(:content))
    end

    def due_date
      if form_params[:due_date]
        return nil if form_params[:due_date] == ""
        Time.zone.parse(form_params[:due_date]).end_of_day
      end
    end
end
