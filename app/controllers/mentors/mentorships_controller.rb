class Mentors::MentorshipsController < ApplicationController
  def new
    @mentorship = Mentorship.new
  end

  def create
    @mentorship = Mentorship.new(mentee: current_user).setup_mentor(nickname: setup_mentorship_params[:mentor_nickname])
    redirect_to [current_school, current_studio, :mentors, :me, show_mentorship_modal: @mentorship.id]
  end

  def destroy
    @mentorship = Mentorship.find_by(random_id: params[:id])
    if authorize! :destroy, @mentorship
      @mentorship.mentor.destroy
    end
    if current_user.student?
      redirect_to [current_school, current_studio, :mentors, :me]
    else
      redirect_to [current_school, current_studio, :mentors, @mentorship.mentee]
    end
  end

  private
    def setup_mentorship_params
      params.require(:setup_mentorship).permit(:mentor_nickname)
    end
end
