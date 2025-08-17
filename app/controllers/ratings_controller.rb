class RatingsController < ApplicationController
  before_action :set_rating, only: [:edit, :update, :destroy]

  def new
    @rating = submission.new_rating
  end

  def create
    @rating = Rating.new(rating_params.merge({ user: current_user }))
    if @rating.save!
      respond_to do |format|
        format.html { redirect_back fallback_location: current_studio_root_path }
        format.js
      end
    else
      head :error
    end
  end

  def edit
  end

  def update
    @rating.update(rating_params)
  end

  def destroy
    @rating.archive
  end

  private

    def set_rating
      @rating = Rating.find_by(random_id: params[:id])
      authorize! :update, @rating
    end

    def rating_params
      params.require(:rating).permit(:comment, :overall, :rateable_type, :rateable_id, :submission_type, :submission_id)
    end

    def submission
      @_submission ||= rating_params[:submission_type].constantize.find_by(id: rating_params[:submission_id])
    end
end
