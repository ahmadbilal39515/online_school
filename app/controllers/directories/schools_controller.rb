class Directories::SchoolsController < ApplicationController
  def show
    @directory = DirectoryFacade.new(current_school)
  end
end
