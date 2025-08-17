class Tracking::SmartMethodsController < TrackingController
  before_action :set_smart_method, only: [:edit, :update, :destroy]

  def index
    if params[:archived].present?
      @smart_methods = current_studio.smart_methods.by_category.alphabetically.archived
    else
      @smart_methods = current_studio.smart_methods.by_category.alphabetically.active
    end
  end

  def new
    @smart_method = current_studio.smart_methods.build
  end

  def create
    @smart_method = current_studio.smart_methods.build(method_params)
    if @smart_method.save!
      redirect_to [current_school, current_studio, :tracking, :smart_methods],
        notice: "Method added successfully"
    else
      render "new"
    end
  end

  def edit
  end

  def update
    @smart_method.update!(method_params)
    redirect_to [current_school, current_studio, :tracking, :smart_methods], notice: "Method updated successfully"
  end

  def destroy
    if @smart_method.archived?
      @smart_method.unarchive
      redirect_to [current_school, current_studio, :tracking, :smart_methods], notice: "Method unarchived successfully"
    else
      @smart_method.archive
      redirect_to [current_school, current_studio, :tracking, :smart_methods], notice: "Method archived successfully"
    end
  end

  private

    def set_smart_method
      @smart_method = SmartMethod.unscoped.find_by(random_id: params[:id])
    end

    def method_params
      params.require(:smart_method).permit(
        :category_id,
        :name,
        :description,
        :unit_of_measure,
        :unit_of_measure_plural,
        :verb_present_tense,
        :verb_past_tense,
        :additional_question,
        :additional_question_requirement,
        :random_id,
        :points_conversion,
        :swap_verb_unit_order,
        :structure
      )
    end
end
