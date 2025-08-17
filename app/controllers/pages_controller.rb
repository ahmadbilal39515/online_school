class PagesController < ApplicationController
  def home
    redirect_to current_school if user_signed_in?
  end
end
