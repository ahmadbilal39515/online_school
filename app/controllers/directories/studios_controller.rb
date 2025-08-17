class Directories::StudiosController < ApplicationController
  def show
    @users = current_studio.students.alphabetically.includes(:council_memberships, avatar_attachment: :blob)
  end
end
