class Admin::EveryonesController < AdminController
  include SearchSortPaginate

  def show
    authorize! :see_all_network, User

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

  private

  def valid_sort_columns
    %w[first_name last_name email]
  end

  def valid_search_columns
    %w[first_name last_name email computed_user_type main_school_name computed_primary_studio]
  end

  def load_users
    if params[:archived].present?
      @users = User.archived
    else
      @users = User.active
    end

    @users = apply_everyones_search(@users) if has_search_params?
    @users = apply_database_sort(@users) if sort_params[:sort].present? && valid_sort_columns.include?(sort_params[:sort])
    @total_count = @users.count
    @users = apply_database_pagination(@users)
    @users = User.with_school_display_attributes(@users, current_school)
  end

  def apply_database_sort(users_relation)
    column = sort_params[:sort]
    direction = sort_direction

    users_relation.order("users.#{column} #{direction}")
  end

  def apply_database_pagination(users_relation)
    page = (params[:page] || 0).to_i
    size = params[:size].to_i.positive? ? params[:size].to_i : 20
    offset = page * size

    users_relation.limit(size).offset(offset)
  end

  def apply_everyones_search(users_relation)
    return users_relation unless has_search_params?

    search_params.each do |key, value|
      next if value.blank?
      next unless valid_search_columns.include?(key)

      case key
      when 'first_name', 'last_name', 'email'
        users_relation = users_relation.where("users.#{key} ILIKE ?", "%#{value}%")
      when 'computed_user_type'
        search_value = value.downcase.gsub(/\s+/, '_')
        users_relation = users_relation.where("users.role ILIKE ?", "%#{search_value}%")
      when 'main_school_name'
        users_relation = users_relation
          .joins("LEFT JOIN school_enrollments se_search ON se_search.user_id = users.id")
          .joins("LEFT JOIN schools schools_search ON schools_search.id = se_search.school_id")
          .where("schools_search.name ILIKE ?", "%#{value}%")
          .distinct
      when 'computed_primary_studio'
        users_relation = users_relation
          .joins("LEFT JOIN school_enrollments se_studio_search ON se_studio_search.user_id = users.id")
          .joins("LEFT JOIN studio_enrollments studio_enr_search ON studio_enr_search.school_enrollment_id = se_studio_search.id")
          .joins("LEFT JOIN studios studios_search ON studios_search.id = studio_enr_search.studio_id")
          .where("studios_search.name ILIKE ? AND studios_search.archived_at IS NULL", "%#{value}%")
          .distinct
      end
    end

    users_relation
  end
end
