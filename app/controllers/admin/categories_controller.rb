class Admin::CategoriesController < AdminController
  before_action :set_category, only: [:edit, :update, :destroy]

  def index
    if params[:context] == "school"
      @categories = current_school.categories.includes(:badges, :smart_methods).by_studio.alphabetically
    else
      @categories = current_studio.categories.includes(:badges, :smart_methods).by_studio.alphabetically
    end

    if params[:archived] == "true"
      @categories = @categories.archived
    else
      @categories = @categories.active
    end
  end

  def new
    @category = Category.new
  end

  def create
    @category = Category.new(category_params)
    if @category.save
      redirect_to [current_school, current_studio, :admin, :categories], notice: "Category added successfully"
    else
      render "new"
    end
  end

  def edit
  end

  def update
    @category.update(category_params)
    redirect_to [current_school, current_studio, :admin, :categories], notice: "Category updated successfully"
  end

  def destroy
    if @category.archived?
      @category.unarchive
      redirect_to school_studio_admin_categories_path(current_school, current_studio, archived: true), notice: "Category unarchived successfully"
    else
      @category.archive
      redirect_to school_studio_admin_categories_path(current_school, current_studio), notice: "Category archived successfully"
    end
  end

  private

    def set_category
      @category = Category.find_by(random_id: params[:id])
    end

    def category_params
      params.require(:category).permit(:name, :studio_id)
    end
end
