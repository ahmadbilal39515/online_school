class PostBoardsController < ApplicationController
  def show
    @post_board = PostBoard.find_by(studio: current_studio, random_id: params[:id])
  end
end
