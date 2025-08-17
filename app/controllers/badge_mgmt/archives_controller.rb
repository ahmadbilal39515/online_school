class BadgeMgmt::ArchivesController < ApplicationController
  def show
    @badges = current_studio.badges.includes(:category).archived.recently_edited
  end
end
