class Progress::PeerReviewsController < ApplicationController
  def create
    @peer_review = PeerReview.new(peer_review_params)
    @peer_review.save!
    redirect_back fallback_location: current_studio_root_path
  end

  def update
    @peer_review = PeerReview.find_by(id: params[:id])
    @peer_review.update(peer_review_params)
    redirect_back fallback_location: current_studio_root_path
  end

  private

    def peer_review_params
      params.require(:peer_review).permit(:status, :peer_reviewable_type, :peer_reviewable_id).merge({
        status_changed_at: Time.now, reviewer: current_user
      })
    end
end
