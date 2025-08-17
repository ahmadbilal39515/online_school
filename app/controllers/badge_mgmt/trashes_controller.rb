class BadgeMgmt::TrashesController < ApplicationController
  def show
    @badges = current_studio.badges.includes(:category).trash.recently_edited
  end
end
