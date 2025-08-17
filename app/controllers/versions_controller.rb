class VersionsController < ApplicationController
  def show
    @version = Version.find_by(random_id: params[:id])
  end
end
