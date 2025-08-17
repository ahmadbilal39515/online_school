# app/controllers/concerns/search_sort_paginate.rb
module SearchSortPaginate
  extend ActiveSupport::Concern

  included do
    helper_method :sort_column, :sort_direction
  end

  def apply_search(users_relation)
    conditions = []
    values = []

    search_params.each do |key, value|
      next if value.blank?

      if valid_search_columns.include?(key)
        conditions << "#{key} ILIKE ?"
        values << "%#{value}%"
      end
    end

    return users_relation.to_a if conditions.empty?

    subquery = users_relation.to_sql
    search_sql = "SELECT * FROM (#{subquery}) AS users_with_attributes WHERE #{conditions.join(' AND ')}"
    User.find_by_sql([search_sql] + values)
  end

  def apply_sort(users_array)
    users_array.sort_by! do |user|
      value = case sort_column
              when 'first_name' then user.first_name
              when 'last_name' then user.last_name
              when 'email' then user.email
              when 'computed_user_type' then user.computed_user_type
              when 'main_school_name' then user.main_school_name
              when 'computed_primary_studio' then user.computed_primary_studio
              end
      value.to_s.downcase
    end

    users_array.reverse! if sort_direction == 'desc'
    users_array
  end

  def paginate(users)
    page = (params[:page] || 0).to_i
    size = (params[:size] || 20).to_i
    offset = page * size
    users[offset, size] || []
  end

  def search_params
    permitted_params = params.permit(:page, :size, :school_id, :studio_id, :archived, :context, 
                                    :sort, :direction, *valid_search_columns.map(&:to_sym))
    permitted_params.slice(*valid_search_columns.map(&:to_sym))
  end

  def sort_params
    permitted_params = params.permit(:page, :size, :school_id, :studio_id, :archived, :context, 
                                    :sort, :direction, *valid_search_columns.map(&:to_sym))
    permitted_params.slice(:sort, :direction)
  end

  def valid_sort_columns
    # Override this method in controllers that need different columns
    %w[first_name last_name computed_user_type computed_primary_studio]
  end

  def valid_search_columns
    valid_sort_columns
  end

  def sort_column
    valid_sort_columns.include?(sort_params[:sort]) ? sort_params[:sort] : 'first_name'
  end

  def sort_direction
    %w[asc desc].include?(sort_params[:direction]) ? sort_params[:direction] : 'asc'
  end

  def has_search_params?
    search_params.values.any?(&:present?)
  end
end
