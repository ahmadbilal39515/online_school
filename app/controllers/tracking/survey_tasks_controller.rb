class Tracking::SurveyTasksController < TrackingController
  before_action :set_survey, only: [:show, :edit, :update, :destroy]

  def show
  end

  def create
    @survey = new_survey

    if current_studio.create_challenge @survey, challenge_params
      update_quality_scoring_task(@survey)
      redirect_back fallback_location: current_studio_root_path, notice: "Challenge added successfully"
    end
  end

  def edit
  end

  def update
    current_studio.update_challenge @survey, survey_params, challenge_params
    update_quality_scoring_task(@survey)
    redirect_back fallback_location: current_studio_root_path, notice: "Challenge updated successfully"
  end

  private

    def set_survey
      @survey = current_studio.challenges.find_by(random_id: params[:id]).challengeable
    end

    def form_params
      params.require(:survey_task).permit(:due_date, :due_date_time, :name,
        :description, :time_field, :date_field, :required,
        :can_have_points_claimed, :points_target, :points_instructions,
        :status, :guide_notes, :mentor_notes,
        :number_of_peer_approvals_required, :has_soft_deadline,
        :min_rating, :max_rating,
        :category_id,
        :has_quality_scoring, :has_reviewed_results, :can_self_review, :reviewee_group_type,
        assignee_ids: [], assigned_reviewee_ids: [],
        quality_scoring_task: [:due_date, :due_date_time, assignee_ids: []],
        questions_attributes: [:id, :content, :rating, :comment, :_destroy])
    end

    def survey_params
      form_params.slice(:name, :description, :category_id, :reviewee_group_type, :assigned_reviewee_ids, :questions_attributes, :has_quality_scoring, :has_reviewed_results, :can_self_review, :points_target, :points_instructions, :min_rating, :max_rating)
    end

    def challenge_params
      form_params.slice(:required, :status, :guide_notes, :mentor_notes,
        :can_have_points_claimed, :number_of_peer_approvals_required,
        :has_soft_deadline, :assignee_ids).merge({
        creator: current_user, due_date: due_date,
      })
    end

    def new_survey
      SurveyTask.new(survey_params)
    end

    def update_quality_scoring_task survey
      return nil unless form_params[:has_quality_scoring] == "1"
      survey.update_quality_scoring_task(form_params[:has_quality_scoring], quality_scoring_challengeable_params, quality_scoring_challenge_params)
    end

    def due_date
      if form_params[:due_date]
        return nil if form_params[:due_date] == ""
        DueDateParser.new(form_params).parse
      end
    end

    def quality_scoring_challengeable_params
      {}
    end

    def quality_scoring_challenge_params
      form_params[:quality_scoring_task].slice(:assignee_ids).merge({
        due_date: quality_scoring_due_date, creator: current_user,
        status: form_params[:status], required: form_params[:required]
      })
    end

    def quality_scoring_due_date
      if form_params[:quality_scoring_task][:due_date]
        return nil if form_params[:quality_scoring_task][:due_date] == ""
        DueDateParser.new(form_params[:quality_scoring_task]).parse
      end
    end
end
