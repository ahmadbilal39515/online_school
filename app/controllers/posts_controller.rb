class PostsController < ApplicationController
  before_action :set_post, only: [:show, :edit, :update, :destroy]

  def show
  end

  def new
    @post = post_board.posts.build
  end

  def create
    @post = post_board.posts.build(post_params.merge({ creator: current_user, status: "published" }))
    if (authorize! :create, @post) && @post.save!
      redirect_to [current_school, current_studio, @post]
    else
      render "new"
    end
  end

  def edit
  end

  def update
    @post.update(post_params)
    redirect_to [current_school, current_studio, post_board, @post]
  end

  def destroy
    @post.archive
    respond_to do |format|
      format.html { redirect_to [current_school, current_studio, current_studio.post_board] }
      format.js
    end
  end

  private
    def set_post
      @post = Post.find_by(random_id: params[:id])
      authorize! params[:action].to_sym, @post
    end

    def post_board
      @_post_board ||= PostBoard.find_by(studio: current_studio, random_id: params[:post_board_id])
    end

    def post_params
      params.require(:post).permit(:title, :content, :should_notify_everyone_in_studio)
    end
end
