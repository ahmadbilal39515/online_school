class PostPinsController < ApplicationController
  before_action :set_post

  def create
    @post.pin
    redirect_to [current_school, current_studio, @post.post_board]
  end

  def destroy
    @post.unpin
    redirect_to [current_school, current_studio, @post.post_board]
  end

  private

    def set_post
      @post = Post.find_by(random_id: params[:post_id])
      authorize! params[:action].to_sym, @post
    end
end
