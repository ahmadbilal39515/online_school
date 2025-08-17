class Mentors::MesController < ApplicationController
  def show
    @user = current_user
  end
end
