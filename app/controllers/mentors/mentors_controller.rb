class Mentors::MentorsController < ApplicationController
  def show
    @mentorship = Mentorship.find_by(mentee: mentee, mentor: mentor)
  end

  private

    def mentee
      @_mentee ||= User.find_by(random_id: params[:user_id])
    end

    def mentor
      @_mentor ||= User.find_by(random_id: params[:id])
    end
end
