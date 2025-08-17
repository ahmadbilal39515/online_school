class CommentsController < ApplicationController
  before_action :set_comment, only: [:edit, :update, :destroy]

  def show
    @comment = Comment.new(comment_params)
  end

  def create
    @comment = Comment.new(comment_params.merge({ user: current_user, status: "published" }))
    if (authorize! :create, @comment) && @comment.save
      respond_to do |format|
        format.html { redirect_back fallback_location: current_studio_root_path }
        format.js
      end
    else
      head :error
    end
  end

  def edit
    authorize! :edit, @comment
  end

  def update
    authorize! :update, @comment
    @comment.update(comment_params)
  end

  def destroy
    authorize! :destroy, @comment
    @comment.archive
  end

  private

    def set_comment
      @comment = Comment.find_by(random_id: params[:id])
    end

    def comment_params
      params.require(:comment).permit(:content, :commentable_type, :commentable_id, :host_id)
    end
end
