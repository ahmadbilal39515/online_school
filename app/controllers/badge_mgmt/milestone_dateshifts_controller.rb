class BadgeMgmt::MilestoneDateshiftsController < ApplicationController
  before_action :set_milestone, only: [:new, :create]

  def new
  end

  def create
    @milestone.dateshift_challenges(minutes_difference: minutes_difference)
    redirect_to [current_school, current_studio, :badge_mgmt, badge]
  end

  private

    def set_milestone
      @milestone = milestone
    end

    def badge
      current_studio.badges.find_by(random_id: params[:badge_id])
    end

    def milestone
      badge.milestones.find_by(id: params[:milestone_id])
    end

    def dateshift_params
      params.require(:dateshift).permit(:due_date, :due_date_time, :source_datetime)
    end

    def minutes_difference
      source_time = Time.zone.parse(dateshift_params[:source_datetime])
      target_time = DueDateParser.new(dateshift_params).parse
      difference_in_seconds = target_time - source_time
      (difference_in_seconds / 60).to_i
    end
end
